# AgroField

Aplicación móvil (Flutter) para el manejo agrícola de una finca: registro de
cosecha por lote y clasificación, ventas, mermas, gastos, mano de obra e
inventario de cajas — con soporte **offline-first** y sincronización a
Supabase cuando hay conexión.

## Características

- **Cosecha por lote y clasificación** — cada lote se registra con sus
  cajas cosechadas desglosadas por clasificación (ej. "Primera",
  "Segunda"), con corrección posterior vía **ajustes de cosecha**
  (sin editar nunca el registro original).
- **Ventas y mermas** — con validación de disponibilidad real (cosechado
  − vendido − merma) por clasificación, incluyendo ajustes aplicados.
- **Cierre de lote** — con validación de la invariante
  `cosechado = vendido + merma` antes de permitirlo.
- **Anulaciones** — venta, gasto y pago de mano de obra se pueden anular
  sin borrar el historial: se agrega un registro de anulación aparte,
  nunca se edita ni se elimina el original.
- **Gastos y mano de obra** — asociables a un sector o a un lote
  específico.
- **Inventario de cajas** — ledger de movimientos (compra, salida por
  cosecha, retorno por venta/merma, ajustes, cajas dañadas).
- **Reportes** — rentabilidad por lote, por periodo, resumen por sector,
  gastos por categoría.
- **Funciona sin internet** — todo se escribe primero en una base local;
  la sincronización a Supabase ocurre en segundo plano cuando hay
  conexión, sin bloquear al usuario.

## Stack técnico

| Capa | Tecnología |
|---|---|
| UI | Flutter |
| Manejo de estado / DI | Riverpod |
| Base de datos local | Drift (SQLite) |
| Backend / sincronización remota | Supabase (Postgres + Auth) |

## Arquitectura

El proyecto sigue una arquitectura por capas, con dependencias apuntando
siempre hacia el dominio:

```
presentation → application → domain ← data
```

- **`domain/`** — entidades, value objects y servicios de negocio puros
  (sin dependencias externas). Contiene las reglas duras del sistema:
  calculadoras de disponibilidad, rentabilidad, inventario, y el
  validador de cierre de lote.
- **`application/`** — casos de uso (un archivo por acción: registrar
  venta, cerrar lote, anular gasto, etc.), cada uno orquesta uno o más
  repositorios y aplica las reglas de negocio antes de escribir.
- **`data/`** — implementación concreta: tablas Drift, mappers
  (local ↔ JSON remoto), repositorios, y el motor de sincronización.
- **`presentation/`** — pantallas y providers de Riverpod por feature
  (lotes, sectores, gastos, mano de obra, reportes, etc.).
- **`sync/`** — motor de sincronización: cola de salida (`outbox`) para
  push a Supabase, y servicio de pull incremental por tabla con cursor.

### Principios de diseño clave

- **Registros transaccionales son append-only.** Ventas, gastos, pagos y
  ajustes de cosecha nunca se editan ni se borran — una corrección
  siempre se modela como un registro nuevo (anulación o ajuste) que
  referencia al original.
- **Multi-tenant simple.** `tenant_id = auth.uid()` directamente, sin
  tabla de tenants ni roles.
- **Auth es la única excepción al patrón offline-first** — login,
  registro y recuperación de contraseña van directo contra Supabase Auth,
  sin pasar por la cola de sincronización.
- **Un caso de uso, una responsabilidad.** Si una operación toca 2+
  repositorios, se envuelve en una transacción explícita
  (`TransactionRunner`) para que no quede a medias.

## Estructura de carpetas

```
lib/
├── application/       # Casos de uso, organizados por feature
├── core/
│   ├── di/             # Providers de Riverpod (inyección de dependencias)
│   ├── session/         # Sesión actual (usuario, tenant, dispositivo)
│   └── theme/
├── data/
│   ├── local/          # Tablas Drift, mappers, outbox
│   ├── remote/          # Cliente y writer de Supabase
│   └── repositories_impl/
├── domain/
│   ├── entities/
│   ├── repositories/    # Interfaces (contratos)
│   ├── services/        # Calculadoras y validadores
│   └── value_objects/
├── presentation/       # Pantallas y providers por feature
├── shared/             # Widgets y formatters reutilizables
└── sync/               # Motor de sincronización (push/pull)
```

## Requisitos

- Flutter SDK (canal estable)
- Una instancia de [Supabase](https://supabase.com) con el esquema del
  proyecto ya aplicado

## Configuración

1. Clona el repositorio e instala las dependencias:

   ```bash
   flutter pub get
   ```

2. Configura las credenciales de Supabase (URL y anon key) según el
   mecanismo que use el proyecto (variables de entorno / archivo de
   configuración local).

3. Corre la app:

   ```bash
   flutter run
   ```

## Tests

```bash
flutter test
```

## Estado del proyecto

En desarrollo activo. Ver el historial de commits y el changelog interno
para el detalle de correcciones y decisiones de arquitectura recientes.