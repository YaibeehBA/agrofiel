import 'package:drift/drift.dart';
import 'package:agrofield_app/domain/entities/gasto.dart';
import 'package:agrofield_app/domain/repositories/repositorios_transaccionales.dart';

import '../local/database.dart';
import '../local/mappers/gasto_mapper.dart';
import '../local/outbox_writer.dart';

/// Append-only real: `gastos` nunca se actualiza. `registrarAnulacion`
/// inserta una fila nueva en `anulaciones_gasto`.
///  Las consultas resuelven `Gasto.estaAnulado` con una sola
/// consulta `isIn` contra esa tabla, no N+1 por fila.
class GastoRepositoryImpl implements GastoRepository {
  final AppDatabase _db;
  GastoRepositoryImpl(this._db);

  @override
  Future<void> registrarGasto(Gasto gasto) async {
    await _db.transaction(() async {
      final companion = gastoACompanion(gasto);
      await _db.into(_db.gastos).insert(companion);
      await encolarOutbox(
        _db,
        tabla: 'gastos',
        registroId: gasto.sync.id,
        operacion: 'insert',
        payload: gastoToJson(gasto),
      );
    });
  }

  @override
  Future<void> registrarAnulacion(AnulacionGasto anulacion) async {
    await _db.transaction(() async {
      final companion = anulacionGastoACompanion(anulacion);
      await _db.into(_db.anulacionesGasto).insert(companion);
      await encolarOutbox(
        _db,
        tabla: 'anulaciones_gasto',
        registroId: anulacion.sync.id,
        operacion: 'insert',
        payload: anulacionGastoToJson(anulacion),
      );
    });
  }

  Future<List<Gasto>> _mapearConAnulados(List<GastoRow> filas) async {
    if (filas.isEmpty) return [];
    final ids = filas.map((f) => f.id).toList();
    final anulaciones = await (_db.select(_db.anulacionesGasto)
          ..where((t) => t.gastoId.isIn(ids) & t.eliminado.equals(false)))
        .get();
    final idsAnulados = anulaciones.map((a) => a.gastoId).toSet();
    return filas
        .map((f) => gastoDesdeFila(f, anulado: idsAnulados.contains(f.id)))
        .toList();
  }

  @override
  Future<List<Gasto>> obtenerPorPeriodo(
      String tenantId, DateTime desde, DateTime hasta) async {
    final filas = await (_db.select(_db.gastos)
          ..where((t) =>
              t.tenantId.equals(tenantId) &
              t.eliminado.equals(false) &
              t.fecha.isBiggerOrEqualValue(desde) &
              t.fecha.isSmallerOrEqualValue(hasta)))
        .get();
    return _mapearConAnulados(filas);
  }

  @override
  Future<List<Gasto>> obtenerPorLote(String loteId) async {
    final filas = await (_db.select(_db.gastos)
          ..where((t) => t.loteId.equals(loteId) & t.eliminado.equals(false)))
        .get();
    return _mapearConAnulados(filas);
  }

  @override
  Future<List<Gasto>> obtenerPorSector(String sectorId) async {
    final filas = await (_db.select(_db.gastos)
          ..where(
              (t) => t.sectorId.equals(sectorId) & t.eliminado.equals(false)))
        .get();
    return _mapearConAnulados(filas);
  }
}
