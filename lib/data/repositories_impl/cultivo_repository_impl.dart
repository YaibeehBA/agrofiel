import 'package:drift/drift.dart';
import 'package:agrofield_app/domain/entities/catalogos.dart';
import 'package:agrofield_app/domain/repositories/repositorios_catalogo.dart';

import '../local/database.dart';
import '../local/mappers/catalogos_mapper.dart';
import '../local/outbox_writer.dart';

class CultivoRepositoryImpl implements CultivoRepository {
  final AppDatabase _db;
  CultivoRepositoryImpl(this._db);

  @override
  Future<void> crear(Cultivo cultivo) async {
    await _db.transaction(() async {
      await _db.into(_db.cultivos).insert(cultivoACompanion(cultivo));
      await encolarOutbox(
        _db,
        tabla: 'cultivos',
        registroId: cultivo.sync.id,
        operacion: 'insert',
        payload: cultivoToJson(cultivo),
      );
    });
  }

  @override
  Future<void> actualizar(Cultivo cultivo) async {
    await _db.transaction(() async {
      final companion = cultivoACompanion(cultivo);
      await (_db.update(_db.cultivos)
            ..where((t) => t.id.equals(cultivo.sync.id)))
          .write(companion);
      await encolarOutbox(
        _db,
        tabla: 'cultivos',
        registroId: cultivo.sync.id,
        operacion: 'update',
        payload: cultivoToJson(cultivo),
      );
    });
  }

  @override
  Future<void> eliminar(String id) async {
    await _db.transaction(() async {
      final ahora = DateTime.now();
      final companion = CultivosCompanion(
        eliminado: const Value(true),
        actualizadoEn: Value(ahora),
        sincronizado: const Value(false),
      );
      await (_db.update(_db.cultivos)..where((t) => t.id.equals(id)))
          .write(companion);
      await encolarOutbox(
        _db,
        tabla: 'cultivos',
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
  Future<List<Cultivo>> obtenerActivos(String tenantId) async {
    final filas = await (_db.select(_db.cultivos)
          ..where((t) =>
              t.tenantId.equals(tenantId) &
              t.eliminado.equals(false) &
              t.activo.equals(true)))
        .get();
    return filas.map(cultivoDesdeFila).toList();
  }
}
