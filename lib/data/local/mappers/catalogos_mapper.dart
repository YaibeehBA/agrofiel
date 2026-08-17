import 'package:drift/drift.dart';
import 'package:agrofield_app/domain/entities/catalogos.dart';
import 'package:agrofield_app/domain/value_objects/enums.dart';
import 'package:agrofield_app/domain/value_objects/sync_metadata.dart';

import '../database.dart';

/// Convención seguida en todos los mappers de este archivo: 
/// `xDesdeFila` construye la entidad de dominio a partir
/// de la fila Drift; `xACompanion` construye el Companion para insertar o
/// actualizar en Drift a partir de la entidad de dominio. Nunca se expone un
/// tipo Drift fuera de la capa `data`.

SyncMetadata _syncDesdeFila({
  required String id,
  required String tenantId,
  required DateTime creadoEn,
  required DateTime actualizadoEn,
  required bool eliminado,
  required int version,
  required bool sincronizado,
  required String? dispositivoId,
}) =>
    SyncMetadata(
      id: id,
      tenantId: tenantId,
      creadoEn: creadoEn,
      actualizadoEn: actualizadoEn,
      eliminado: eliminado,
      version: version,
      sincronizado: sincronizado,
      dispositivoId: dispositivoId,
    );

/// Serializa las columnas de sincronización a JSON con nombres snake_case,
/// igual que las columnas en Postgres. Usado por TODAS las funciones
/// `xToJson()` de este archivo (y los demás mappers) para construir el
/// payload que se guarda en `outbox_sync.payload_json`.
Map<String, dynamic> _syncToJson(SyncMetadata s) => {
      'id': s.id,
      'tenant_id': s.tenantId,
      'creado_en': s.creadoEn.toIso8601String(),
      'actualizado_en': s.actualizadoEn.toIso8601String(),
      'eliminado': s.eliminado,
      'version': s.version,
      'sincronizado': s.sincronizado,
      'dispositivo_id': s.dispositivoId,
    };

// ---------------------------------------------------------------- Sector
Sector sectorDesdeFila(SectorRow fila) => Sector(
      sync: _syncDesdeFila(
        id: fila.id,
        tenantId: fila.tenantId,
        creadoEn: fila.creadoEn,
        actualizadoEn: fila.actualizadoEn,
        eliminado: fila.eliminado,
        version: fila.version,
        sincronizado: fila.sincronizado,
        dispositivoId: fila.dispositivoId,
      ),
      nombre: fila.nombre,
      activo: fila.activo,
    );

SectoresCompanion sectorACompanion(Sector s) => SectoresCompanion.insert(
      id: s.sync.id,
      tenantId: s.sync.tenantId,
      nombre: s.nombre,
      activo: Value(s.activo),
      creadoEn: Value(s.sync.creadoEn),
      actualizadoEn: Value(s.sync.actualizadoEn),
      eliminado: Value(s.sync.eliminado),
      version: Value(s.sync.version),
      sincronizado: Value(s.sync.sincronizado),
      dispositivoId: Value(s.sync.dispositivoId),
    );

Map<String, dynamic> sectorToJson(Sector s) => {
      ..._syncToJson(s.sync),
      'nombre': s.nombre,
      'activo': s.activo,
    };

// --------------------------------------------------------------- Cultivo
Cultivo cultivoDesdeFila(CultivoRow fila) => Cultivo(
      sync: _syncDesdeFila(
        id: fila.id,
        tenantId: fila.tenantId,
        creadoEn: fila.creadoEn,
        actualizadoEn: fila.actualizadoEn,
        eliminado: fila.eliminado,
        version: fila.version,
        sincronizado: fila.sincronizado,
        dispositivoId: fila.dispositivoId,
      ),
      nombre: fila.nombre,
      activo: fila.activo,
    );

CultivosCompanion cultivoACompanion(Cultivo c) => CultivosCompanion.insert(
      id: c.sync.id,
      tenantId: c.sync.tenantId,
      nombre: c.nombre,
      activo: Value(c.activo),
      creadoEn: Value(c.sync.creadoEn),
      actualizadoEn: Value(c.sync.actualizadoEn),
      eliminado: Value(c.sync.eliminado),
      version: Value(c.sync.version),
      sincronizado: Value(c.sync.sincronizado),
      dispositivoId: Value(c.sync.dispositivoId),
    );

Map<String, dynamic> cultivoToJson(Cultivo c) => {
      ..._syncToJson(c.sync),
      'nombre': c.nombre,
      'activo': c.activo,
    };

// --------------------------------------------------------- Clasificacion
Clasificacion clasificacionDesdeFila(ClasificacionRow fila) => Clasificacion(
      sync: _syncDesdeFila(
        id: fila.id,
        tenantId: fila.tenantId,
        creadoEn: fila.creadoEn,
        actualizadoEn: fila.actualizadoEn,
        eliminado: fila.eliminado,
        version: fila.version,
        sincronizado: fila.sincronizado,
        dispositivoId: fila.dispositivoId,
      ),
      nombre: fila.nombre,
      tipo: TipoClasificacion.fromValorDb(fila.tipo),
      sectorId: fila.sectorId,
      orden: fila.orden,
      activo: fila.activo,
    );

ClasificacionesCompanion clasificacionACompanion(Clasificacion c) =>
    ClasificacionesCompanion.insert(
      id: c.sync.id,
      tenantId: c.sync.tenantId,
      nombre: c.nombre,
      tipo: c.tipo.valorDb,
      sectorId: Value(c.sectorId),
      orden: Value(c.orden),
      activo: Value(c.activo),
      creadoEn: Value(c.sync.creadoEn),
      actualizadoEn: Value(c.sync.actualizadoEn),
      eliminado: Value(c.sync.eliminado),
      version: Value(c.sync.version),
      sincronizado: Value(c.sync.sincronizado),
      dispositivoId: Value(c.sync.dispositivoId),
    );

Map<String, dynamic> clasificacionToJson(Clasificacion c) => {
      ..._syncToJson(c.sync),
      'nombre': c.nombre,
      'tipo': c.tipo.valorDb,
      'sector_id': c.sectorId,
      'orden': c.orden,
      'activo': c.activo,
    };

// ----------------------------------------------------------- Trabajador
Trabajador trabajadorDesdeFila(TrabajadorRow fila) => Trabajador(
      sync: _syncDesdeFila(
        id: fila.id,
        tenantId: fila.tenantId,
        creadoEn: fila.creadoEn,
        actualizadoEn: fila.actualizadoEn,
        eliminado: fila.eliminado,
        version: fila.version,
        sincronizado: fila.sincronizado,
        dispositivoId: fila.dispositivoId,
      ),
      nombre: fila.nombre,
      identificacion: fila.identificacion,
      telefono: fila.telefono,
      activo: fila.activo,
    );

TrabajadoresCompanion trabajadorACompanion(Trabajador t) =>
    TrabajadoresCompanion.insert(
      id: t.sync.id,
      tenantId: t.sync.tenantId,
      nombre: t.nombre,
      identificacion: Value(t.identificacion),
      telefono: Value(t.telefono),
      activo: Value(t.activo),
      creadoEn: Value(t.sync.creadoEn),
      actualizadoEn: Value(t.sync.actualizadoEn),
      eliminado: Value(t.sync.eliminado),
      version: Value(t.sync.version),
      sincronizado: Value(t.sync.sincronizado),
      dispositivoId: Value(t.sync.dispositivoId),
    );

Map<String, dynamic> trabajadorToJson(Trabajador t) => {
      ..._syncToJson(t.sync),
      'nombre': t.nombre,
      'identificacion': t.identificacion,
      'telefono': t.telefono,
      'activo': t.activo,
    };

// ------------------------------------------------------------ Actividad
Actividad actividadDesdeFila(ActividadRow fila) => Actividad(
      sync: _syncDesdeFila(
        id: fila.id,
        tenantId: fila.tenantId,
        creadoEn: fila.creadoEn,
        actualizadoEn: fila.actualizadoEn,
        eliminado: fila.eliminado,
        version: fila.version,
        sincronizado: fila.sincronizado,
        dispositivoId: fila.dispositivoId,
      ),
      nombre: fila.nombre,
      esPersonalizada: fila.esPersonalizada,
      activo: fila.activo,
    );

ActividadesCompanion actividadACompanion(Actividad a) =>
    ActividadesCompanion.insert(
      id: a.sync.id,
      tenantId: a.sync.tenantId,
      nombre: a.nombre,
      esPersonalizada: Value(a.esPersonalizada),
      activo: Value(a.activo),
      creadoEn: Value(a.sync.creadoEn),
      actualizadoEn: Value(a.sync.actualizadoEn),
      eliminado: Value(a.sync.eliminado),
      version: Value(a.sync.version),
      sincronizado: Value(a.sync.sincronizado),
      dispositivoId: Value(a.sync.dispositivoId),
    );

Map<String, dynamic> actividadToJson(Actividad a) => {
      ..._syncToJson(a.sync),
      'nombre': a.nombre,
      'es_personalizada': a.esPersonalizada,
      'activo': a.activo,
    };

// -------------------------------------------------------- CategoriaGasto
CategoriaGasto categoriaGastoDesdeFila(CategoriaGastoRow fila) =>
    CategoriaGasto(
      sync: _syncDesdeFila(
        id: fila.id,
        tenantId: fila.tenantId,
        creadoEn: fila.creadoEn,
        actualizadoEn: fila.actualizadoEn,
        eliminado: fila.eliminado,
        version: fila.version,
        sincronizado: fila.sincronizado,
        dispositivoId: fila.dispositivoId,
      ),
      nombre: fila.nombre,
      activo: fila.activo,
    );

CategoriasGastoCompanion categoriaGastoACompanion(CategoriaGasto c) =>
    CategoriasGastoCompanion.insert(
      id: c.sync.id,
      tenantId: c.sync.tenantId,
      nombre: c.nombre,
      activo: Value(c.activo),
      creadoEn: Value(c.sync.creadoEn),
      actualizadoEn: Value(c.sync.actualizadoEn),
      eliminado: Value(c.sync.eliminado),
      version: Value(c.sync.version),
      sincronizado: Value(c.sync.sincronizado),
      dispositivoId: Value(c.sync.dispositivoId),
    );

Map<String, dynamic> categoriaGastoToJson(CategoriaGasto c) => {
      ..._syncToJson(c.sync),
      'nombre': c.nombre,
      'activo': c.activo,
    };

// -------------------------------------------------------------- Cliente
Cliente clienteDesdeFila(ClienteRow fila) => Cliente(
      sync: _syncDesdeFila(
        id: fila.id,
        tenantId: fila.tenantId,
        creadoEn: fila.creadoEn,
        actualizadoEn: fila.actualizadoEn,
        eliminado: fila.eliminado,
        version: fila.version,
        sincronizado: fila.sincronizado,
        dispositivoId: fila.dispositivoId,
      ),
      nombre: fila.nombre,
      contacto: fila.contacto,
      activo: fila.activo,
    );

ClientesCompanion clienteACompanion(Cliente c) => ClientesCompanion.insert(
      id: c.sync.id,
      tenantId: c.sync.tenantId,
      nombre: c.nombre,
      contacto: Value(c.contacto),
      activo: Value(c.activo),
      creadoEn: Value(c.sync.creadoEn),
      actualizadoEn: Value(c.sync.actualizadoEn),
      eliminado: Value(c.sync.eliminado),
      version: Value(c.sync.version),
      sincronizado: Value(c.sync.sincronizado),
      dispositivoId: Value(c.sync.dispositivoId),
    );

Map<String, dynamic> clienteToJson(Cliente c) => {
      ..._syncToJson(c.sync),
      'nombre': c.nombre,
      'contacto': c.contacto,
      'activo': c.activo,
    };

// ===================================================================
// PULL: JSON remoto (snake_case, mismo shape que xToJson) -> Companion
// local. Usado por PullService . `sincronizado` se fuerza a true
// siempre aquí — si el dato vino del servidor, por definición ya está
// sincronizado, sin importar lo que diga el campo en el JSON remoto.
// ===================================================================

SectoresCompanion sectorDesdeRemoto(Map<String, dynamic> j) =>
    SectoresCompanion.insert(
      id: j['id'] as String,
      tenantId: j['tenant_id'] as String,
      nombre: j['nombre'] as String,
      activo: Value(j['activo'] as bool),
      creadoEn: Value(DateTime.parse(j['creado_en'] as String)),
      actualizadoEn: Value(DateTime.parse(j['actualizado_en'] as String)),
      eliminado: Value(j['eliminado'] as bool),
      version: Value(j['version'] as int),
      sincronizado: const Value(true),
      dispositivoId: Value(j['dispositivo_id'] as String?),
    );

CultivosCompanion cultivoDesdeRemoto(Map<String, dynamic> j) =>
    CultivosCompanion.insert(
      id: j['id'] as String,
      tenantId: j['tenant_id'] as String,
      nombre: j['nombre'] as String,
      activo: Value(j['activo'] as bool),
      creadoEn: Value(DateTime.parse(j['creado_en'] as String)),
      actualizadoEn: Value(DateTime.parse(j['actualizado_en'] as String)),
      eliminado: Value(j['eliminado'] as bool),
      version: Value(j['version'] as int),
      sincronizado: const Value(true),
      dispositivoId: Value(j['dispositivo_id'] as String?),
    );

ClasificacionesCompanion clasificacionDesdeRemoto(Map<String, dynamic> j) =>
    ClasificacionesCompanion.insert(
      id: j['id'] as String,
      tenantId: j['tenant_id'] as String,
      nombre: j['nombre'] as String,
      tipo: j['tipo'] as String,
      sectorId: Value(j['sector_id'] as String?),
      orden: Value(j['orden'] as int),
      activo: Value(j['activo'] as bool),
      creadoEn: Value(DateTime.parse(j['creado_en'] as String)),
      actualizadoEn: Value(DateTime.parse(j['actualizado_en'] as String)),
      eliminado: Value(j['eliminado'] as bool),
      version: Value(j['version'] as int),
      sincronizado: const Value(true),
      dispositivoId: Value(j['dispositivo_id'] as String?),
    );

TrabajadoresCompanion trabajadorDesdeRemoto(Map<String, dynamic> j) =>
    TrabajadoresCompanion.insert(
      id: j['id'] as String,
      tenantId: j['tenant_id'] as String,
      nombre: j['nombre'] as String,
      identificacion: Value(j['identificacion'] as String?),
      telefono: Value(j['telefono'] as String?),
      activo: Value(j['activo'] as bool),
      creadoEn: Value(DateTime.parse(j['creado_en'] as String)),
      actualizadoEn: Value(DateTime.parse(j['actualizado_en'] as String)),
      eliminado: Value(j['eliminado'] as bool),
      version: Value(j['version'] as int),
      sincronizado: const Value(true),
      dispositivoId: Value(j['dispositivo_id'] as String?),
    );

ActividadesCompanion actividadDesdeRemoto(Map<String, dynamic> j) =>
    ActividadesCompanion.insert(
      id: j['id'] as String,
      tenantId: j['tenant_id'] as String,
      nombre: j['nombre'] as String,
      esPersonalizada: Value(j['es_personalizada'] as bool),
      activo: Value(j['activo'] as bool),
      creadoEn: Value(DateTime.parse(j['creado_en'] as String)),
      actualizadoEn: Value(DateTime.parse(j['actualizado_en'] as String)),
      eliminado: Value(j['eliminado'] as bool),
      version: Value(j['version'] as int),
      sincronizado: const Value(true),
      dispositivoId: Value(j['dispositivo_id'] as String?),
    );

CategoriasGastoCompanion categoriaGastoDesdeRemoto(Map<String, dynamic> j) =>
    CategoriasGastoCompanion.insert(
      id: j['id'] as String,
      tenantId: j['tenant_id'] as String,
      nombre: j['nombre'] as String,
      activo: Value(j['activo'] as bool),
      creadoEn: Value(DateTime.parse(j['creado_en'] as String)),
      actualizadoEn: Value(DateTime.parse(j['actualizado_en'] as String)),
      eliminado: Value(j['eliminado'] as bool),
      version: Value(j['version'] as int),
      sincronizado: const Value(true),
      dispositivoId: Value(j['dispositivo_id'] as String?),
    );

ClientesCompanion clienteDesdeRemoto(Map<String, dynamic> j) =>
    ClientesCompanion.insert(
      id: j['id'] as String,
      tenantId: j['tenant_id'] as String,
      nombre: j['nombre'] as String,
      contacto: Value(j['contacto'] as String?),
      activo: Value(j['activo'] as bool),
      creadoEn: Value(DateTime.parse(j['creado_en'] as String)),
      actualizadoEn: Value(DateTime.parse(j['actualizado_en'] as String)),
      eliminado: Value(j['eliminado'] as bool),
      version: Value(j['version'] as int),
      sincronizado: const Value(true),
      dispositivoId: Value(j['dispositivo_id'] as String?),
    );
