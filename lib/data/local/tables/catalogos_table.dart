import 'package:drift/drift.dart';
import 'sync_columns.dart';

/// Espejo local de perfiles_negocio. tenant_id = id del usuario autenticado
/// en Supabase Auth (auth.uid()). No lleva columnas de sincronización propias
/// porque es la raíz del tenant, no un registro sincronizable como los demás.
@DataClassName('PerfilNegocioRow')
class PerfilesNegocio extends Table {
  TextColumn get id => text()();
  TextColumn get nombreNegocio => text()();
  DateTimeColumn get creadoEn => dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get actualizadoEn =>
      dateTime().withDefault(currentDateAndTime)();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('SectorRow')
class Sectores extends Table with SyncColumns {
  TextColumn get nombre => text()();
  BoolColumn get activo => boolean().withDefault(const Constant(true))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('CultivoRow')
class Cultivos extends Table with SyncColumns {
  TextColumn get nombre => text()();
  BoolColumn get activo => boolean().withDefault(const Constant(true))();

  @override
  Set<Column> get primaryKey => {id};
}

/// tipo: 'estandar' | 'personalizada' — validado en el dominio, no como enum
/// nativo de Drift, para mantener el mapeo simple entre capas.
/// sectorId: NULL para clasificaciones estándar (compartidas por todo el
/// negocio); para personalizadas, apunta al invernadero donde se crearon —
/// una clasificación personalizada de un invernadero NO aparece en otro

@DataClassName('ClasificacionRow')
class Clasificaciones extends Table with SyncColumns {
  TextColumn get nombre => text()();
  TextColumn get tipo => text()(); // 'estandar' | 'personalizada'
  TextColumn get sectorId => text().nullable().references(Sectores, #id)();
  IntColumn get orden => integer().withDefault(const Constant(0))();
  BoolColumn get activo => boolean().withDefault(const Constant(true))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('TrabajadorRow')
class Trabajadores extends Table with SyncColumns {
  TextColumn get nombre => text()();
  TextColumn get identificacion => text().nullable()();
  TextColumn get telefono => text().nullable()();
  BoolColumn get activo => boolean().withDefault(const Constant(true))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('ActividadRow')
class Actividades extends Table with SyncColumns {
  TextColumn get nombre => text()();
  BoolColumn get esPersonalizada =>
      boolean().withDefault(const Constant(false))();
  BoolColumn get activo => boolean().withDefault(const Constant(true))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('CategoriaGastoRow')
class CategoriasGasto extends Table with SyncColumns {
  TextColumn get nombre => text()();
  BoolColumn get activo => boolean().withDefault(const Constant(true))();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('ClienteRow')
class Clientes extends Table with SyncColumns {
  TextColumn get nombre => text()();
  TextColumn get contacto => text().nullable()();
  BoolColumn get activo => boolean().withDefault(const Constant(true))();

  @override
  Set<Column> get primaryKey => {id};
}
