import 'package:drift/drift.dart';
import 'sync_columns.dart';

/// Ledger inmutable — solo INSERT, nunca UPDATE de cantidad/tipo.
/// tipo_movimiento: 'entrada_compra' | 'salida_cosecha' | 'retorno_venta' |
/// 'retorno_merma' | 'dañada' | 'entra_reparacion' | 'sale_reparacion'
/// referenciaTipo/referenciaId: trazabilidad opcional ('lote' | 'venta' |
/// 'merma'), nunca se usa para calcular el stock (ver vista derivada).
@DataClassName('MovimientoCajaRow')
class MovimientosCaja extends Table with SyncColumns {
  TextColumn get tipoMovimiento => text()();
  IntColumn get cantidad => integer()();
  DateTimeColumn get fecha => dateTime()();
  TextColumn get referenciaTipo => text().nullable()();
  TextColumn get referenciaId => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}
