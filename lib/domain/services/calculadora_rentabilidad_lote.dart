import '../entities/venta.dart';
import '../entities/gasto.dart';
import '../entities/pago_mano_obra.dart';
import '../entities/merma.dart';
import '../value_objects/dinero.dart';

/// Resultado de rentabilidad de un lote. `utilidadBruta`/`utilidadNeta` se exponen
/// como `double` con signo (pueden ser negativas si el lote dio pérdida
/// real) — `Dinero` se reserva para montos que nunca deben ser negativos
/// (ingresos, gastos, mano de obra). Los valores double están en la unidad
/// decimal (no en centavos).
class RentabilidadLote {
  final Dinero ingresos;
  final Dinero gastosDirectos; // gastos asignados al lote
  final Dinero manoObraDirecta; // pagos asignados al lote
  final double utilidadBruta; // ingresos - gastosDirectos (puede ser < 0)
  final double utilidadNeta; // utilidadBruta - manoObraDirecta (puede ser < 0)
  final double costoPorCaja;
  final double margenPorcentaje; // utilidadNeta / ingresos * 100
  final double porcentajeMerma; // cajasMerma / cajasCosechadas * 100

  const RentabilidadLote({
    required this.ingresos,
    required this.gastosDirectos,
    required this.manoObraDirecta,
    required this.utilidadBruta,
    required this.utilidadNeta,
    required this.costoPorCaja,
    required this.margenPorcentaje,
    required this.porcentajeMerma,
  });
}

class CalculadoraRentabilidadLote {
  RentabilidadLote calcular({
    required List<Venta> ventas,
    required List<Gasto> gastos,
    required List<PagoManoObra> pagos,
    required List<Merma> mermas,
    required int cajasCosechadasTotal,
  }) {
    final ingresos = ventas
        .where((v) => !v.estaAnulada)
        .fold(Dinero.cero, (acc, v) => acc + v.totalVenta);

    final gastosDirectos = gastos
        .where((g) => !g.estaAnulado)
        .fold(Dinero.cero, (acc, g) => acc + g.monto);

    final manoObraDirecta = pagos
        .where((p) => !p.estaAnulado)
        .fold(Dinero.cero, (acc, p) => acc + p.montoTotal);

    // Restas en centavos con signo — a diferencia de Dinero.-, aquí sí se
    // permite negativo porque una pérdida real es un resultado válido que
    // el reporte debe mostrar, no ocultar.
    final utilidadBrutaCentavos = ingresos.centavos - gastosDirectos.centavos;
    final utilidadNetaCentavos =
        utilidadBrutaCentavos - manoObraDirecta.centavos;

    final costoTotalCentavos =
        gastosDirectos.centavos + manoObraDirecta.centavos;
    final costoPorCaja = cajasCosechadasTotal > 0
        ? (costoTotalCentavos / 100) / cajasCosechadasTotal
        : 0.0;

    final margenPorcentaje = ingresos.centavos > 0
        ? (utilidadNetaCentavos / ingresos.centavos) * 100
        : 0.0;

    final cajasMerma =
        mermas.fold(0, (acc, m) => acc + m.cantidadCajas.valor);
    final porcentajeMerma = cajasCosechadasTotal > 0
        ? (cajasMerma / cajasCosechadasTotal) * 100
        : 0.0;

    return RentabilidadLote(
      ingresos: ingresos,
      gastosDirectos: gastosDirectos,
      manoObraDirecta: manoObraDirecta,
      utilidadBruta: utilidadBrutaCentavos / 100,
      utilidadNeta: utilidadNetaCentavos / 100,
      costoPorCaja: costoPorCaja,
      margenPorcentaje: margenPorcentaje,
      porcentajeMerma: porcentajeMerma,
    );
  }
}