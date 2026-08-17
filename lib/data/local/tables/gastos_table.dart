import 'package:drift/drift.dart';
import 'sync_columns.dart';
import 'catalogos_table.dart';
import 'lotes_table.dart';

/// sectorId / loteId opcionales, no excluyentes (ver decisión confirmada):
/// - sectorId: gasto aplicado a un invernadero antes de que exista un lote
///   (ej. compra de insumos de fumigación).
/// - loteId: gasto aplicado a un lote ya cosechado.
/// - ambos NULL: gasto general del negocio.
/// monto en centavos (ver nota en ventas_table.dart). La anulación NO se
/// marca en esta tabla — se registra en AnulacionesGasto (mismo patrón que
/// AnulacionesVenta).
@DataClassName('GastoRow')
class Gastos extends Table with SyncColumns {
  TextColumn get categoriaId => text().references(CategoriasGasto, #id)();
  TextColumn get sectorId => text().nullable().references(Sectores, #id)();
  TextColumn get loteId => text().nullable().references(Lotes, #id)();
  TextColumn get descripcion => text().nullable()();
  IntColumn get montoCentavos => integer()();
  DateTimeColumn get fecha => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('AnulacionGastoRow')
class AnulacionesGasto extends Table with SyncColumns {
  TextColumn get gastoId => text().references(Gastos, #id)();
  TextColumn get motivo => text().nullable()();
  DateTimeColumn get fecha => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}
