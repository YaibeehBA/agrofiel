import 'package:drift/drift.dart';
import 'package:agrofield_app/domain/entities/catalogos.dart';
import 'package:agrofield_app/domain/repositories/repositorios_catalogo.dart';

import '../local/database.dart';
import '../local/mappers/catalogos_mapper.dart';
import '../local/outbox_writer.dart';

class TrabajadorRepositoryImpl implements TrabajadorRepository {
  final AppDatabase _db;
  TrabajadorRepositoryImpl(this._db);

  @override
  Future<void> crear(Trabajador trabajador) async {
    await _db.transaction(() async {
      await _db
          .into(_db.trabajadores)
          .insert(trabajadorACompanion(trabajador));
      await encolarOutbox(
        _db,
        tabla: 'trabajadores',
        registroId: trabajador.sync.id,
        operacion: 'insert',
        payload: trabajadorToJson(trabajador),
      );
    });
  }

  @override
  Future<void> actualizar(Trabajador trabajador) async {
    await _db.transaction(() async {
      final companion = trabajadorACompanion(trabajador);
      await (_db.update(_db.trabajadores)
            ..where((t) => t.id.equals(trabajador.sync.id)))
          .write(companion);
      await encolarOutbox(
        _db,
        tabla: 'trabajadores',
        registroId: trabajador.sync.id,
        operacion: 'update',
        payload: trabajadorToJson(trabajador),
      );
    });
  }

  @override
  Future<void> eliminar(String id) async {
    await _db.transaction(() async {
      final ahora = DateTime.now();
      final companion = TrabajadoresCompanion(
        eliminado: const Value(true),
        actualizadoEn: Value(ahora),
        sincronizado: const Value(false),
      );
      await (_db.update(_db.trabajadores)..where((t) => t.id.equals(id)))
          .write(companion);
      await encolarOutbox(
        _db,
        tabla: 'trabajadores',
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
  Future<List<Trabajador>> obtenerActivos(String tenantId) async {
    final filas = await (_db.select(_db.trabajadores)
          ..where((t) =>
              t.tenantId.equals(tenantId) &
              t.eliminado.equals(false) &
              t.activo.equals(true)))
        .get();
    return filas.map(trabajadorDesdeFila).toList();
  }
}
