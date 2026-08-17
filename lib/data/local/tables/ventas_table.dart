import 'package:drift/drift.dart';
import 'sync_columns.dart';
import 'lotes_table.dart';
import 'catalogos_table.dart';

/// 1 venta = 1 lote (regla confirmada, no reabrir sin aprobación).
/// La anulación NO se marca en esta tabla (violaría append-only) — se
/// registra como una fila nueva en AnulacionesVenta.
@DataClassName('VentaRow')
class Ventas extends Table with SyncColumns {
  TextColumn get loteId => text().references(Lotes, #id)();
  TextColumn get clienteId => text().nullable().references(Clientes, #id)();
  DateTimeColumn get fecha => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Append-only. `UNIQUE(ventaId)` porque una venta solo puede anularse una
/// vez. `VentaRepositoryImpl` hace un LEFT JOIN contra esta tabla para
/// resolver `Venta.estaAnulada` al leer, en vez de leer un campo propio.
@DataClassName('AnulacionVentaRow')
class AnulacionesVenta extends Table with SyncColumns {
  TextColumn get ventaId => text().references(Ventas, #id)();
  TextColumn get motivo => text().nullable()();
  DateTimeColumn get fecha => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Montos monetarios almacenados en CENTAVOS (IntColumn) para evitar errores
/// de precisión con punto flotante. La conversión a/desde Dinero (VO de
/// dominio) ocurre exclusivamente en los mappers de la capa data.
@DataClassName('VentaDetalleRow')
class VentaDetalles extends Table with SyncColumns {
  TextColumn get ventaId => text().references(Ventas, #id)();
  TextColumn get clasificacionId =>
      text().references(Clasificaciones, #id)();
  IntColumn get cantidadCajas => integer()();
  IntColumn get precioUnitarioCentavos => integer()();
  IntColumn get subtotalCentavos => integer()();

  @override
  Set<Column> get primaryKey => {id};
}
