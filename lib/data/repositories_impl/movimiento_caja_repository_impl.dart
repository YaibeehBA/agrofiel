import 'package:drift/drift.dart';
import 'package:agrofield_app/domain/entities/movimiento_caja.dart';
import 'package:agrofield_app/domain/repositories/repositorios_transaccionales.dart';

import '../local/database.dart';
import '../local/mappers/movimiento_caja_mapper.dart';
import '../local/outbox_writer.dart';

/// Ledger inmutable — solo INSERT, nunca UPDATE. No expone ningún método de edición.
class MovimientoCajaRepositoryImpl implements MovimientoCajaRepository {
  final AppDatabase _db;
  MovimientoCajaRepositoryImpl(this._db);

  @override
  Future<void> registrarMovimiento(MovimientoCaja movimiento) async {
    await _db.transaction(() async {
      final companion = movimientoCajaACompanion(movimiento);
      await _db.into(_db.movimientosCaja).insert(companion);
      await encolarOutbox(
        _db,
        tabla: 'movimientos_caja',
        registroId: movimiento.sync.id,
        operacion: 'insert',
        payload: movimientoCajaToJson(movimiento),
      );
    });
  }

  @override
  Future<List<MovimientoCaja>> obtenerPorTenant(String tenantId) async {
    final filas = await (_db.select(_db.movimientosCaja)
          ..where((t) =>
              t.tenantId.equals(tenantId) & t.eliminado.equals(false)))
        .get();
    return filas.map(movimientoCajaDesdeFila).toList();
  }

  @override
  Future<List<MovimientoCaja>> obtenerRecientes(
    String tenantId, {
    required int limite,
    required int desplazamiento,
  }) async {
    final filas = await (_db.select(_db.movimientosCaja)
          ..where((t) =>
              t.tenantId.equals(tenantId) & t.eliminado.equals(false))
          ..orderBy([
            (t) => OrderingTerm.desc(t.fecha),
            (t) => OrderingTerm.desc(t.creadoEn),
          ])
          ..limit(limite, offset: desplazamiento))
        .get();
    return filas.map(movimientoCajaDesdeFila).toList();
  }
}
