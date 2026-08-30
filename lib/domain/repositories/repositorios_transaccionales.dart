import '../entities/lote.dart';
import '../entities/venta.dart';
import '../entities/merma.dart';
import '../entities/movimiento_caja.dart';
import '../entities/gasto.dart';
import '../entities/pago_mano_obra.dart';
import '../entities/compra_cajas.dart';
import '../entities/ajuste_cosecha.dart';

/// Todas las interfaces reciben/devuelven entidades de dominio — nunca tipos
/// de Drift ni DTOs de Supabase. La capa data  es responsable de la
/// traducción, y decide ahí mismo cómo persistir en Drift + poblar el
/// outbox_sync en la misma transacción local.

abstract interface class LoteRepository {
  Future<void> registrarCosecha(Lote lote);
  Future<void> actualizarEstado(String loteId, Lote loteActualizado);
  Future<Lote?> obtenerPorId(String loteId);
  Future<List<Lote>> obtenerActivos(String tenantId);
  Future<List<Lote>> obtenerHistorial(String tenantId);
  Future<List<Lote>> obtenerPorSector(String sectorId);
}

abstract interface class VentaRepository {
  Future<void> registrarVenta(Venta venta);
  Future<void> registrarAnulacion(AnulacionVenta anulacion);
  Future<List<Venta>> obtenerPorLote(String loteId);
}

abstract interface class MermaRepository {
  Future<void> registrarMerma(Merma merma);
  Future<List<Merma>> obtenerPorLote(String loteId);
}

abstract interface class MovimientoCajaRepository {
  Future<void> registrarMovimiento(MovimientoCaja movimiento);
  Future<List<MovimientoCaja>> obtenerPorTenant(String tenantId);

  /// Página del historial, más reciente primero — usado por la UI en vez
  /// de `obtenerPorTenant` (que trae TODO y no escala con miles de
  /// registros acumulados con el tiempo). `obtenerPorTenant` se mantiene
  /// solo para el cálculo del resumen agregado (CalculadoraInventarioCajas
  /// sí necesita el histórico completo para que los totales sean exactos).
  Future<List<MovimientoCaja>> obtenerRecientes(
    String tenantId, {
    required int limite,
    required int desplazamiento,
  });
}

abstract interface class GastoRepository {
  Future<void> registrarGasto(Gasto gasto);
  Future<void> registrarAnulacion(AnulacionGasto anulacion);
  Future<List<Gasto>> obtenerPorPeriodo(
      String tenantId, DateTime desde, DateTime hasta);
  Future<List<Gasto>> obtenerPorLote(String loteId);
  Future<List<Gasto>> obtenerPorSector(String sectorId);
}

abstract interface class PagoManoObraRepository {
  Future<void> registrarPago(PagoManoObra pago);
  Future<void> registrarAnulacion(AnulacionPagoManoObra anulacion);
  Future<List<PagoManoObra>> obtenerPorTrabajador(String trabajadorId);
  Future<List<PagoManoObra>> obtenerPorLote(String loteId);
  Future<List<PagoManoObra>> obtenerPorSector(String sectorId);
}

/// Compras de cajas fiadas — append-only (no hay edición ni anulación,
/// decisión confirmada). `obtenerRecientes` sigue el mismo patrón paginado
/// que `MovimientoCajaRepository.obtenerRecientes` (ver `ListaPaginada` en
/// shared/widgets).
abstract interface class CompraCajasRepository {
  Future<void> registrarCompra(CompraCajas compra);
  Future<CompraCajas?> obtenerPorId(String id);
  Future<List<CompraCajas>> obtenerRecientes(
    String tenantId, {
    required int limite,
    required int desplazamiento,
  });
}

/// Abonos — ledger inmutable de pagos a una compra fiada.
abstract interface class AbonoCompraCajasRepository {
  Future<void> registrarAbono(AbonoCompraCajas abono);
  Future<List<AbonoCompraCajas>> obtenerPorCompra(String compraCajasId);
}

/// Ajustes a la cosecha ya registrada — ledger inmutable (solo INSERT),
/// mismo principio que AbonoCompraCajasRepository. La cantidad real
/// cosechada de una clasificación se deriva sumando el original
/// (LoteClasificacion) más todos sus ajustes — nunca se edita el
/// original. Ver CalculadoraCosechaAjustada.
abstract interface class AjusteCosechaRepository {
  Future<void> registrarAjuste(AjusteCosecha ajuste);
  Future<List<AjusteCosecha>> obtenerPorLote(String loteId);
}
