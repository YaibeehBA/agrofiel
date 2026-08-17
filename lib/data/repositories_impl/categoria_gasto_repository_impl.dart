import 'package:drift/drift.dart';
import 'package:agrofield_app/domain/entities/catalogos.dart';
import 'package:agrofield_app/domain/repositories/repositorios_catalogo.dart';

import '../local/database.dart';
import '../local/mappers/catalogos_mapper.dart';
import '../local/outbox_writer.dart';

class CategoriaGastoRepositoryImpl implements CategoriaGastoRepository {
  final AppDatabase _db;
  CategoriaGastoRepositoryImpl(this._db);

  @override
  Future<void> crear(CategoriaGasto categoria) async {
    await _db.transaction(() async {
      await _db
          .into(_db.categoriasGasto)
          .insert(categoriaGastoACompanion(categoria));
      await encolarOutbox(
        _db,
        tabla: 'categorias_gasto',
        registroId: categoria.sync.id,
        operacion: 'insert',
        payload: categoriaGastoToJson(categoria),
      );
    });
  }

  @override
  Future<void> actualizar(CategoriaGasto categoria) async {
    await _db.transaction(() async {
      final companion = categoriaGastoACompanion(categoria);
      await (_db.update(_db.categoriasGasto)
            ..where((t) => t.id.equals(categoria.sync.id)))
          .write(companion);
      await encolarOutbox(
        _db,
        tabla: 'categorias_gasto',
        registroId: categoria.sync.id,
        operacion: 'update',
        payload: categoriaGastoToJson(categoria),
      );
    });
  }

  @override
  Future<void> eliminar(String id) async {
    await _db.transaction(() async {
      final ahora = DateTime.now();
      final companion = CategoriasGastoCompanion(
        eliminado: const Value(true),
        actualizadoEn: Value(ahora),
        sincronizado: const Value(false),
      );
      await (_db.update(_db.categoriasGasto)..where((t) => t.id.equals(id)))
          .write(companion);
      await encolarOutbox(
        _db,
        tabla: 'categorias_gasto',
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
  Future<List<CategoriaGasto>> obtenerActivas(String tenantId) async {
    final filas = await (_db.select(_db.categoriasGasto)
          ..where((t) =>
              t.tenantId.equals(tenantId) &
              t.eliminado.equals(false) &
              t.activo.equals(true)))
        .get();
    return filas.map(categoriaGastoDesdeFila).toList();
  }
}
