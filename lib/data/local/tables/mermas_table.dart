import 'package:drift/drift.dart';
import 'sync_columns.dart';
import 'lotes_table.dart';
import 'catalogos_table.dart';

@DataClassName('MermaRow')
class Mermas extends Table with SyncColumns {
  TextColumn get loteId => text().references(Lotes, #id)();
  TextColumn get clasificacionId =>
      text().references(Clasificaciones, #id)();
  IntColumn get cantidadCajas => integer()();
  TextColumn get motivo => text().nullable()();
  DateTimeColumn get fecha => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}
