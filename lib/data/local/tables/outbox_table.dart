import 'package:drift/drift.dart';

/// Cola de operaciones pendientes de sincronizar. No existe en
/// Postgres — es exclusiva del cliente. Cada caso de uso que escribe en una
/// tabla de negocio inserta también una fila aquí, dentro de la misma
/// transacción Drift.
///
/// tabla: nombre de la tabla destino (ej. 'ventas', 'gastos').
/// operacion: 'insert' | 'update'.
/// payloadJson: snapshot serializado del registro a enviar.
/// intentos: contador de reintentos fallidos (para backoff exponencial).
@DataClassName('OutboxSyncRow')
class OutboxSync extends Table {
  TextColumn get id => text()();
  TextColumn get tabla => text()();
  TextColumn get registroId => text()();
  TextColumn get operacion => text()(); // 'insert' | 'update'
  TextColumn get payloadJson => text()();
  DateTimeColumn get creadoEn => dateTime().withDefault(currentDateAndTime)();
  IntColumn get intentos => integer().withDefault(const Constant(0))();
  TextColumn get ultimoError => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}
