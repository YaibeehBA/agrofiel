import 'package:drift/drift.dart';
import 'package:agrofield_app/domain/entities/venta.dart';
import 'package:agrofield_app/domain/repositories/repositorios_transaccionales.dart';

import '../local/database.dart';
import '../local/mappers/venta_mapper.dart';
import '../local/outbox_writer.dart';

/// Append-only real: `ventas` nunca se actualiza. `registrarAnulacion`
/// inserta una fila nueva en `anulaciones_venta` (ver decisión confirmada:
/// opción 1, tabla separada en vez de UPDATE). `obtenerPorLote` resuelve
/// `Venta.estaAnulada` consultando esa tabla, no un campo propio.
class VentaRepositoryImpl implements VentaRepository {
  final AppDatabase _db;
  VentaRepositoryImpl(this._db);

  @override
  Future<void> registrarVenta(Venta venta) async {
    await _db.transaction(() async {
      final companionVenta = ventaACompanion(venta);
      await _db.into(_db.ventas).insert(companionVenta);
      await encolarOutbox(
        _db,
        tabla: 'ventas',
        registroId: venta.sync.id,
        operacion: 'insert',
        payload: ventaToJson(venta),
      );

      for (final detalle in venta.detalles) {
        final companionDetalle = ventaDetalleACompanion(detalle);
        await _db.into(_db.ventaDetalles).insert(companionDetalle);
        await encolarOutbox(
          _db,
          tabla: 'venta_detalles',
          registroId: detalle.sync.id,
          operacion: 'insert',
          payload: ventaDetalleToJson(detalle),
        );
      }
    });
  }

  @override
  Future<void> registrarAnulacion(AnulacionVenta anulacion) async {
    await _db.transaction(() async {
      final companion = anulacionVentaACompanion(anulacion);
      await _db.into(_db.anulacionesVenta).insert(companion);
      await encolarOutbox(
        _db,
        tabla: 'anulaciones_venta',
        registroId: anulacion.sync.id,
        operacion: 'insert',
        payload: anulacionVentaToJson(anulacion),
      );
    });
  }

  @override
  Future<List<Venta>> obtenerPorLote(String loteId) async {
    final filasVenta = await (_db.select(_db.ventas)
          ..where((t) => t.loteId.equals(loteId) & t.eliminado.equals(false)))
        .get();

    final ventas = <Venta>[];
    for (final filaVenta in filasVenta) {
      final filasDetalle = await (_db.select(_db.ventaDetalles)
            ..where((t) =>
                t.ventaId.equals(filaVenta.id) & t.eliminado.equals(false)))
          .get();

      final anulacion = await (_db.select(_db.anulacionesVenta)
            ..where((t) =>
                t.ventaId.equals(filaVenta.id) & t.eliminado.equals(false)))
          .getSingleOrNull();

      ventas.add(ventaDesdeFila(
        filaVenta,
        detalles: filasDetalle.map(ventaDetalleDesdeFila).toList(),
        anulada: anulacion != null,
      ));
    }
    return ventas;
  }
}
