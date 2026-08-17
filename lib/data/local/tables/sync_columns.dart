import 'package:drift/drift.dart';

/// Columnas de sincronización obligatorias en toda tabla transaccional/catálogo,
/// reflejo exacto de las columnas definidas en el DDL de Postgres
///
/// id, tenant_id, creado_en, actualizado_en, eliminado, version, sincronizado, dispositivo_id
mixin SyncColumns on Table {
  TextColumn get id => text()();
  TextColumn get tenantId => text()();
  DateTimeColumn get creadoEn =>
      dateTime().withDefault(currentDateAndTime)();
  DateTimeColumn get actualizadoEn =>
      dateTime().withDefault(currentDateAndTime)();
  BoolColumn get eliminado => boolean().withDefault(const Constant(false))();
  IntColumn get version => integer().withDefault(const Constant(1))();
  BoolColumn get sincronizado =>
      boolean().withDefault(const Constant(false))();
  TextColumn get dispositivoId => text().nullable()();
}
