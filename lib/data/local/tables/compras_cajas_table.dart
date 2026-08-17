import 'package:drift/drift.dart';
import 'sync_columns.dart';

/// tipo_caja: 'nueva' | 'usada' (precio libre, ver decisión confirmada).
/// Append-only — no hay UPDATE.
@DataClassName('CompraCajasRow')
class ComprasCajas extends Table with SyncColumns {
  IntColumn get cantidadCajas => integer()();
  TextColumn get tipoCaja => text()(); // 'nueva' | 'usada'
  IntColumn get montoTotalCentavos => integer()();
  DateTimeColumn get fecha => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Ledger inmutable de abonos — el saldo pendiente de una compra se
/// deriva sumando estos registros, nunca se guarda como contador (ver
/// CalculadoraSaldoCompraCajas).
@DataClassName('AbonoCompraCajasRow')
class AbonosCompraCajas extends Table with SyncColumns {
  TextColumn get compraCajasId => text().references(ComprasCajas, #id)();
  IntColumn get montoCentavos => integer()();
  DateTimeColumn get fecha => dateTime()();
  TextColumn get nota => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}
