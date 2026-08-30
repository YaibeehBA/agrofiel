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

/// Ledger de correcciones a la cosecha ya registrada — solo INSERT, nunca
/// UPDATE (ver domain/entities/ajuste_cosecha.dart). La cantidad real de
/// una clasificación en un lote se deriva sumando
/// LoteClasificaciones.cantidadCajas (el original, nunca se toca) más
/// todos sus AjustesCosecha.
@DataClassName('AjusteCosechaRow')
class AjustesCosecha extends Table with SyncColumns {
  TextColumn get loteId => text().references(Lotes, #id)();
  TextColumn get clasificacionId =>
      text().references(Clasificaciones, #id)();
  /// Positivo o negativo, nunca cero (validado en el caso de uso).
  IntColumn get diferenciaCajas => integer()();
  TextColumn get motivo => text().nullable()();
  DateTimeColumn get fecha => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}
