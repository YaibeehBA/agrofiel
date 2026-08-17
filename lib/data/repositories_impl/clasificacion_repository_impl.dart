import 'package:drift/drift.dart';
import 'package:agrofield_app/domain/entities/catalogos.dart';
import 'package:agrofield_app/domain/repositories/repositorios_catalogo.dart';

import '../local/database.dart';
import '../local/mappers/catalogos_mapper.dart';
import '../local/outbox_writer.dart';

class ClasificacionRepositoryImpl implements ClasificacionRepository {
  final AppDatabase _db;
  ClasificacionRepositoryImpl(this._db);

  @override
  Future<void> crear(Clasificacion clasificacion) async {
    await _db.transaction(() async {
      await _db
          .into(_db.clasificaciones)
          .insert(clasificacionACompanion(clasificacion));
      await encolarOutbox(
        _db,
        tabla: 'clasificaciones',
        registroId: clasificacion.sync.id,
        operacion: 'insert',
        payload: clasificacionToJson(clasificacion),
      );
    });
  }

  @override
  Future<void> actualizar(Clasificacion clasificacion) async {
    await _db.transaction(() async {
      final companion = clasificacionACompanion(clasificacion);
      await (_db.update(_db.clasificaciones)
            ..where((t) => t.id.equals(clasificacion.sync.id)))
          .write(companion);
      await encolarOutbox(
        _db,
        tabla: 'clasificaciones',
        registroId: clasificacion.sync.id,
        operacion: 'update',
        payload: clasificacionToJson(clasificacion),
      );
    });
  }

  @override
  Future<void> eliminar(String id) async {
    await _db.transaction(() async {
      final ahora = DateTime.now();
      final companion = ClasificacionesCompanion(
        eliminado: const Value(true),
        actualizadoEn: Value(ahora),
        sincronizado: const Value(false),
      );
      await (_db.update(_db.clasificaciones)..where((t) => t.id.equals(id)))
          .write(companion);
      await encolarOutbox(
        _db,
        tabla: 'clasificaciones',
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
  Future<List<Clasificacion>> obtenerActivas(String tenantId) async {
    final filas = await (_db.select(_db.clasificaciones)
          ..where((t) =>
              t.tenantId.equals(tenantId) &
              t.eliminado.equals(false) &
              t.activo.equals(true))
          ..orderBy([(t) => OrderingTerm.asc(t.orden)]))
        .get();
    return filas.map(clasificacionDesdeFila).toList();
  }

  @override
  Future<List<Clasificacion>> obtenerActivasParaSector(
      String tenantId, String sectorId) async {
    final filas = await (_db.select(_db.clasificaciones)
          ..where((t) =>
              t.tenantId.equals(tenantId) &
              t.eliminado.equals(false) &
              t.activo.equals(true) &
              (t.sectorId.isNull() | t.sectorId.equals(sectorId)))
          ..orderBy([(t) => OrderingTerm.asc(t.orden)]))
        .get();
    return filas.map(clasificacionDesdeFila).toList();
  }
}
