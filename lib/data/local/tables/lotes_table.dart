import 'package:drift/drift.dart';
import 'sync_columns.dart';
import 'catalogos_table.dart';

/// estado: 'abierto' | 'cerrado'
@DataClassName('LoteRow')
class Lotes extends Table with SyncColumns {
  TextColumn get cultivoId => text().references(Cultivos, #id)();
  TextColumn get sectorId => text().references(Sectores, #id)();
  DateTimeColumn get fechaCosecha => dateTime()();
  TextColumn get estado => text().withDefault(const Constant('abierto'))();
  IntColumn get cajasCosechadasTotal =>
      integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('LoteClasificacionRow')
class LoteClasificaciones extends Table with SyncColumns {
  TextColumn get loteId => text().references(Lotes, #id)();
  TextColumn get clasificacionId =>
      text().references(Clasificaciones, #id)();
  IntColumn get cantidadCajas => integer()();

  @override
  Set<Column> get primaryKey => {id};
}
