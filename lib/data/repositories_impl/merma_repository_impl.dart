import 'package:drift/drift.dart';
import 'package:agrofield_app/domain/entities/merma.dart';
import 'package:agrofield_app/domain/repositories/repositorios_transaccionales.dart';

import '../local/database.dart';
import '../local/mappers/merma_mapper.dart';
import '../local/outbox_writer.dart';

/// Append-only, sin excepción — una merma nunca se edita ni se anula
/// (no existe "reverso de merma" en las reglas de negocio confirmadas).
class MermaRepositoryImpl implements MermaRepository {
  final AppDatabase _db;
  MermaRepositoryImpl(this._db);

  @override
  Future<void> registrarMerma(Merma merma) async {
    await _db.transaction(() async {
      final companion = mermaACompanion(merma);
      await _db.into(_db.mermas).insert(companion);
      await encolarOutbox(
        _db,
        tabla: 'mermas',
        registroId: merma.sync.id,
        operacion: 'insert',
        payload: mermaToJson(merma),
      );
    });
  }

  @override
  Future<List<Merma>> obtenerPorLote(String loteId) async {
    final filas = await (_db.select(_db.mermas)
          ..where((t) => t.loteId.equals(loteId) & t.eliminado.equals(false)))
        .get();
    return filas.map(mermaDesdeFila).toList();
  }
}
