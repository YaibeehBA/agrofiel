import 'package:drift/drift.dart';
import 'package:agrofield_app/domain/entities/pago_mano_obra.dart';
import 'package:agrofield_app/domain/repositories/repositorios_transaccionales.dart';

import '../local/database.dart';
import '../local/mappers/pago_mano_obra_mapper.dart';
import '../local/outbox_writer.dart';

/// Append-only real: `pagos_mano_obra` nunca se actualiza.
/// `registrarAnulacion` inserta una fila nueva en
/// `anulaciones_pago_mano_obra` 
class PagoManoObraRepositoryImpl implements PagoManoObraRepository {
  final AppDatabase _db;
  PagoManoObraRepositoryImpl(this._db);

  @override
  Future<void> registrarPago(PagoManoObra pago) async {
    await _db.transaction(() async {
      final companion = pagoManoObraACompanion(pago);
      await _db.into(_db.pagosManoObra).insert(companion);
      await encolarOutbox(
        _db,
        tabla: 'pagos_mano_obra',
        registroId: pago.sync.id,
        operacion: 'insert',
        payload: pagoManoObraToJson(pago),
      );
    });
  }

  @override
  Future<void> registrarAnulacion(AnulacionPagoManoObra anulacion) async {
    await _db.transaction(() async {
      final companion = anulacionPagoManoObraACompanion(anulacion);
      await _db.into(_db.anulacionesPagoManoObra).insert(companion);
      await encolarOutbox(
        _db,
        tabla: 'anulaciones_pago_mano_obra',
        registroId: anulacion.sync.id,
        operacion: 'insert',
        payload: anulacionPagoManoObraToJson(anulacion),
      );
    });
  }

  Future<List<PagoManoObra>> _mapearConAnulados(
      List<PagoManoObraRow> filas) async {
    if (filas.isEmpty) return [];
    final ids = filas.map((f) => f.id).toList();
    final anulaciones = await (_db.select(_db.anulacionesPagoManoObra)
          ..where((t) => t.pagoId.isIn(ids) & t.eliminado.equals(false)))
        .get();
    final idsAnulados = anulaciones.map((a) => a.pagoId).toSet();
    return filas
        .map((f) =>
            pagoManoObraDesdeFila(f, anulado: idsAnulados.contains(f.id)))
        .toList();
  }

  @override
  Future<List<PagoManoObra>> obtenerPorTrabajador(String trabajadorId) async {
    final filas = await (_db.select(_db.pagosManoObra)
          ..where((t) =>
              t.trabajadorId.equals(trabajadorId) & t.eliminado.equals(false)))
        .get();
    return _mapearConAnulados(filas);
  }

  @override
  Future<List<PagoManoObra>> obtenerPorLote(String loteId) async {
    final filas = await (_db.select(_db.pagosManoObra)
          ..where((t) => t.loteId.equals(loteId) & t.eliminado.equals(false)))
        .get();
    return _mapearConAnulados(filas);
  }

  @override
  Future<List<PagoManoObra>> obtenerPorSector(String sectorId) async {
    final filas = await (_db.select(_db.pagosManoObra)
          ..where(
              (t) => t.sectorId.equals(sectorId) & t.eliminado.equals(false)))
        .get();
    return _mapearConAnulados(filas);
  }
}
