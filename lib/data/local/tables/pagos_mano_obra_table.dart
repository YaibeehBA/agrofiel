import 'package:drift/drift.dart';
import 'sync_columns.dart';
import 'catalogos_table.dart';
import 'lotes_table.dart';

/// modalidad: 'jornal_completo' | 'medio_jornal' | 'por_horas' | 'por_tarea'
/// sectorId / loteId: misma regla opcional que en Gastos.
/// cantidad: horas, tareas o jornales según la modalidad (no fijo).
/// valorUnitario/montoTotal en centavos. La anulación NO se marca aquí — se
/// registra en AnulacionesPagoManoObra (mismo patrón que AnulacionesVenta).
@DataClassName('PagoManoObraRow')
class PagosManoObra extends Table with SyncColumns {
  TextColumn get trabajadorId => text().references(Trabajadores, #id)();
  TextColumn get actividadId => text().references(Actividades, #id)();
  TextColumn get sectorId => text().nullable().references(Sectores, #id)();
  TextColumn get loteId => text().nullable().references(Lotes, #id)();
  TextColumn get modalidad => text()();
  RealColumn get cantidad => real()();
  IntColumn get valorUnitarioCentavos => integer()();
  IntColumn get montoTotalCentavos => integer()();
  DateTimeColumn get fecha => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

@DataClassName('AnulacionPagoManoObraRow')
class AnulacionesPagoManoObra extends Table with SyncColumns {
  TextColumn get pagoId => text().references(PagosManoObra, #id)();
  TextColumn get motivo => text().nullable()();
  DateTimeColumn get fecha => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}
