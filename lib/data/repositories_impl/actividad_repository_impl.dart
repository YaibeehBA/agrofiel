import 'package:drift/drift.dart';
import 'package:agrofield_app/domain/entities/catalogos.dart';
import 'package:agrofield_app/domain/repositories/repositorios_catalogo.dart';

import '../local/database.dart';
import '../local/mappers/catalogos_mapper.dart';
import '../local/outbox_writer.dart';

class ActividadRepositoryImpl implements ActividadRepository {
  final AppDatabase _db;
  ActividadRepositoryImpl(this._db);

  @override
  Future<void> crear(Actividad actividad) async {
    await _db.transaction(() async {
      await _db.into(_db.actividades).insert(actividadACompanion(actividad));
      await encolarOutbox(
        _db,
        tabla: 'actividades',
        registroId: actividad.sync.id,
        operacion: 'insert',
        payload: actividadToJson(actividad),
      );
    });
  }

  @override
  Future<void> actualizar(Actividad actividad) async {
    await _db.transaction(() async {
      final companion = actividadACompanion(actividad);
      await (_db.update(_db.actividades)
            ..where((t) => t.id.equals(actividad.sync.id)))
          .write(companion);
      await encolarOutbox(
        _db,
        tabla: 'actividades',
        registroId: actividad.sync.id,
        operacion: 'update',
        payload: actividadToJson(actividad),
      );
    });
  }

  @override
  Future<void> eliminar(String id) async {
    await _db.transaction(() async {
      final ahora = DateTime.now();
      final companion = ActividadesCompanion(
        eliminado: const Value(true),
        actualizadoEn: Value(ahora),
        sincronizado: const Value(false),
      );
      await (_db.update(_db.actividades)..where((t) => t.id.equals(id)))
          .write(companion);
      await encolarOutbox(
        _db,
        tabla: 'actividades',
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

  @override
  Future<List<Actividad>> obtenerActivas(String tenantId) async {
    final filas = await (_db.select(_db.actividades)
          ..where((t) =>
              t.tenantId.equals(tenantId) &
              t.eliminado.equals(false) &
              t.activo.equals(true)))
        .get();
    return filas.map(actividadDesdeFila).toList();
  }
}
