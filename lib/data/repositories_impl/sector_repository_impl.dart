import 'package:drift/drift.dart';
import 'package:agrofield_app/domain/entities/catalogos.dart';
import 'package:agrofield_app/domain/repositories/repositorios_catalogo.dart';

import '../local/database.dart';
import '../local/mappers/catalogos_mapper.dart';
import '../local/outbox_writer.dart';

/// Patrón seguido por TODOS los repositorios de catálogo (Cultivo,
/// Clasificacion, Trabajador, Actividad, CategoriaGasto, Cliente): cada
/// escritura ocurre en una transacción Drift que también encola el outbox.
/// Nunca se hace DELETE físico — `eliminar()` es soft delete vía `eliminado`.
class SectorRepositoryImpl implements SectorRepository {
  final AppDatabase _db;
  SectorRepositoryImpl(this._db);

  @override
  Future<void> crear(Sector sector) async {
    await _db.transaction(() async {
      await _db.into(_db.sectores).insert(sectorACompanion(sector));
      await encolarOutbox(
        _db,
        tabla: 'sectores',
        registroId: sector.sync.id,
        operacion: 'insert',
        payload: sectorToJson(sector),
      );
    });
  }

  @override
  Future<void> actualizar(Sector sector) async {
    await _db.transaction(() async {
      final companion = sectorACompanion(sector);
      await (_db.update(_db.sectores)
            ..where((t) => t.id.equals(sector.sync.id)))
          .write(companion);
      await encolarOutbox(
        _db,
        tabla: 'sectores',
        registroId: sector.sync.id,
        operacion: 'update',
        payload: sectorToJson(sector),
      );
    });
  }

  @override
  Future<void> eliminar(String id) async {
    await _db.transaction(() async {
      final ahora = DateTime.now();
      final companion = SectoresCompanion(
        eliminado: const Value(true),
        actualizadoEn: Value(ahora),
        sincronizado: const Value(false),
      );
      await (_db.update(_db.sectores)..where((t) => t.id.equals(id)))
          .write(companion);
      await encolarOutbox(
        _db,
        tabla: 'sectores',
        registroId: id,
        operacion: 'update',
        payload: {
          'id': id,
          'eliminado': true,
          'actualizado_en': ahora.toIso8601String(),
          'sincronizado': false,
        },
      );
    });
  }

  /// Inverso exacto de `eliminar()` — mismo patrón, `eliminado: false`.
  @override
  Future<void> reactivar(String id) async {
    await _db.transaction(() async {
      final ahora = DateTime.now();
      final companion = SectoresCompanion(
        eliminado: const Value(false),
        actualizadoEn: Value(ahora),
        sincronizado: const Value(false),
      );
      await (_db.update(_db.sectores)..where((t) => t.id.equals(id)))
          .write(companion);
      await encolarOutbox(
        _db,
        tabla: 'sectores',
        registroId: id,
        operacion: 'update',
        payload: {
          'id': id,
          'eliminado': false,
          'actualizado_en': ahora.toIso8601String(),
          'sincronizado': false,
        },
      );
    });
  }

  @override
  Future<List<Sector>> obtenerActivos(String tenantId) async {
    final filas = await (_db.select(_db.sectores)
          ..where((t) =>
              t.tenantId.equals(tenantId) &
              t.eliminado.equals(false) &
              t.activo.equals(true)))
        .get();
    return filas.map(sectorDesdeFila).toList();
  }

  @override
  Future<List<Sector>> obtenerEliminados(String tenantId) async {
    final filas = await (_db.select(_db.sectores)
          ..where((t) =>
              t.tenantId.equals(tenantId) & t.eliminado.equals(true)))
        .get();
    return filas.map(sectorDesdeFila).toList();
  }
}
