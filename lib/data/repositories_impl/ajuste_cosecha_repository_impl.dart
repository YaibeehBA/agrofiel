import 'package:drift/drift.dart';
import 'package:agrofield_app/domain/entities/ajuste_cosecha.dart';
import 'package:agrofield_app/domain/repositories/repositorios_transaccionales.dart';

import '../local/database.dart';
import '../local/mappers/ajuste_cosecha_mapper.dart';
import '../local/outbox_writer.dart';

/// Ledger inmutable — solo INSERT, nunca UPDATE (ver AjusteCosecha). No
/// expone ningún método de edición, mismo patrón que
/// MovimientoCajaRepositoryImpl / AbonoCompraCajasRepositoryImpl.
class AjusteCosechaRepositoryImpl implements AjusteCosechaRepository {
  final AppDatabase _db;
  AjusteCosechaRepositoryImpl(this._db);

  @override
  Future<void> registrarAjuste(AjusteCosecha ajuste) async {
    await _db.transaction(() async {
      final companion = ajusteCosechaACompanion(ajuste);
      await _db.into(_db.ajustesCosecha).insert(companion);
      await encolarOutbox(
        _db,
        tabla: 'ajustes_cosecha',
        registroId: ajuste.sync.id,
        operacion: 'insert',
        payload: ajusteCosechaToJson(ajuste),
      );
    });
  }

  @override
  Future<List<AjusteCosecha>> obtenerPorLote(String loteId) async {
    final filas = await (_db.select(_db.ajustesCosecha)
          ..where(
              (t) => t.loteId.equals(loteId) & t.eliminado.equals(false)))
        .get();
    return filas.map(ajusteCosechaDesdeFila).toList();
  }
}
