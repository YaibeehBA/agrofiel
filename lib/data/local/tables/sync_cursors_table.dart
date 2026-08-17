import 'package:drift/drift.dart';

/// Cursor de pull incremental por tabla — exclusivamente local, NUNCA se
/// sincroniza (no tiene columnas de SyncColumns, no aparece en el DDL de
/// Postgres). Guarda hasta qué `actualizado_en` remoto ya se trajo, para
/// que el próximo pull solo pida filas más nuevas que eso en vez de
/// descargar la tabla completa cada vez.
@DataClassName('SyncCursorRow')
class SyncCursors extends Table {
  TextColumn get tabla => text()();
  DateTimeColumn get ultimaSincronizacion => dateTime()();

  @override
  Set<Column> get primaryKey => {tabla};
}
