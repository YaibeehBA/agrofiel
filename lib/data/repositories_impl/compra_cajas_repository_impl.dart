import 'package:drift/drift.dart';
import 'package:agrofield_app/domain/entities/compra_cajas.dart';
import 'package:agrofield_app/domain/repositories/repositorios_transaccionales.dart';

import '../local/database.dart';
import '../local/mappers/compra_cajas_mapper.dart';
import '../local/outbox_writer.dart';

class CompraCajasRepositoryImpl implements CompraCajasRepository {
  final AppDatabase _db;
  CompraCajasRepositoryImpl(this._db);

  @override
  Future<void> registrarCompra(CompraCajas compra) async {
    await _db.transaction(() async {
      final companion = compraCajasACompanion(compra);
      await _db.into(_db.comprasCajas).insert(companion);
      await encolarOutbox(
        _db,
        tabla: 'compras_cajas',
        registroId: compra.sync.id,
        operacion: 'insert',
        payload: compraCajasToJson(compra),
      );
    });
  }

  @override
  Future<CompraCajas?> obtenerPorId(String id) async {
    final fila = await (_db.select(_db.comprasCajas)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    return fila == null ? null : compraCajasDesdeFila(fila);
  }

  @override
  Future<List<CompraCajas>> obtenerRecientes(
    String tenantId, {
    required int limite,
    required int desplazamiento,
  }) async {
    final filas = await (_db.select(_db.comprasCajas)
          ..where((t) =>
              t.tenantId.equals(tenantId) & t.eliminado.equals(false))
          ..orderBy([
            (t) => OrderingTerm.desc(t.fecha),
            (t) => OrderingTerm.desc(t.creadoEn),
          ])
          ..limit(limite, offset: desplazamiento))
        .get();
    return filas.map(compraCajasDesdeFila).toList();
  }
}
