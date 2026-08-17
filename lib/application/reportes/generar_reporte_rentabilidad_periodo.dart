import 'package:agrofield_app/domain/entities/lote.dart';
import 'package:agrofield_app/domain/repositories/repositorios_transaccionales.dart';
import 'package:agrofield_app/domain/services/calculadora_rentabilidad_lote.dart';
import 'package:agrofield_app/domain/value_objects/dinero.dart';
import 'package:agrofield_app/core/session/sesion_actual.dart';

/// Detalle de un lote dentro del reporte de período, para que la UI pueda
/// mostrar tanto el total agregado como el desglose por lote sin una
/// segunda consulta.
class DetalleLotePeriodo {
  final Lote lote;
  final RentabilidadLote rentabilidad;
  const DetalleLotePeriodo(this.lote, this.rentabilidad);
}

class RentabilidadPeriodo {
  final Dinero ingresos;
  final Dinero gastosDirectos;
  final Dinero manoObraDirecta;
  final double utilidadBruta;
  final double utilidadNeta;
  final double margenPorcentaje;
  final double porcentajeMerma;
  final List<DetalleLotePeriodo> detallePorLote;

  const RentabilidadPeriodo({
    required this.ingresos,
    required this.gastosDirectos,
    required this.manoObraDirecta,
    required this.utilidadBruta,
    required this.utilidadNeta,
    required this.margenPorcentaje,
    required this.porcentajeMerma,
    required this.detallePorLote,
  });
}

/// Agrega la rentabilidad de TODOS los lotes cuya `fechaCosecha` cae dentro
/// del rango — no reprocesa ventas/gastos/pagos sueltos por fecha (esos
/// repositorios no filtran por fecha excepto Gasto), sino que reutiliza el
/// resultado por lote ya calculado por `CalculadoraRentabilidadLote` y suma.
/// `costoPorCaja` no se agrega aquí (no tiene sentido promediar costos por
/// caja de lotes distintos) — se recalculan margen/utilidad a partir de las
/// sumas totales, igual que hace el propio `CalculadoraRentabilidadLote`
/// para un solo lote.
class GenerarReporteRentabilidadPeriodo {
  final LoteRepository _loteRepo;
  final VentaRepository _ventaRepo;
  final GastoRepository _gastoRepo;
  final PagoManoObraRepository _pagoRepo;
  final MermaRepository _mermaRepo;
  final SesionActual _sesion;
  final CalculadoraRentabilidadLote _calculadora;

  GenerarReporteRentabilidadPeriodo(
    this._loteRepo,
    this._ventaRepo,
    this._gastoRepo,
    this._pagoRepo,
    this._mermaRepo,
    this._sesion, {
    CalculadoraRentabilidadLote? calculadora,
  }) : _calculadora = calculadora ?? CalculadoraRentabilidadLote();

  Future<RentabilidadPeriodo> ejecutar({
    required DateTime desde,
    required DateTime hasta,
  }) async {
    final todosLosLotes = await _loteRepo.obtenerHistorial(_sesion.tenantId);
    final lotesDelPeriodo = todosLosLotes
        .where((l) =>
            !l.fechaCosecha.isBefore(desde) && !l.fechaCosecha.isAfter(hasta))
        .toList();

    final detalles = <DetalleLotePeriodo>[];
    for (final lote in lotesDelPeriodo) {
      final ventas = await _ventaRepo.obtenerPorLote(lote.sync.id);
      final gastos = await _gastoRepo.obtenerPorLote(lote.sync.id);
      final pagos = await _pagoRepo.obtenerPorLote(lote.sync.id);
      final mermas = await _mermaRepo.obtenerPorLote(lote.sync.id);

      final rentabilidad = _calculadora.calcular(
        ventas: ventas,
        gastos: gastos,
        pagos: pagos,
        mermas: mermas,
        cajasCosechadasTotal: lote.cajasCosechadasTotal.valor,
      );
      detalles.add(DetalleLotePeriodo(lote, rentabilidad));
    }

    final ingresos = detalles.fold(
        Dinero.cero, (acc, d) => acc + d.rentabilidad.ingresos);
    final gastosDirectos = detalles.fold(
        Dinero.cero, (acc, d) => acc + d.rentabilidad.gastosDirectos);
    final manoObraDirecta = detalles.fold(
        Dinero.cero, (acc, d) => acc + d.rentabilidad.manoObraDirecta);

    final utilidadBruta = (ingresos.centavos - gastosDirectos.centavos) / 100;
    final utilidadNeta = utilidadBruta - (manoObraDirecta.centavos / 100);
    final margenPorcentaje =
        ingresos.centavos > 0 ? (utilidadNeta * 100 / ingresos.valorDecimal) : 0.0;

    final totalCajasCosechadas = lotesDelPeriodo.fold(
        0, (acc, l) => acc + l.cajasCosechadasTotal.valor);
    final totalCajasMerma = detalles.fold(
        0.0,
        (acc, d) =>
            acc + (d.rentabilidad.porcentajeMerma / 100) * d.lote.cajasCosechadasTotal.valor);
    final porcentajeMerma =
        totalCajasCosechadas > 0 ? (totalCajasMerma / totalCajasCosechadas) * 100 : 0.0;

    return RentabilidadPeriodo(
      ingresos: ingresos,
      gastosDirectos: gastosDirectos,
      manoObraDirecta: manoObraDirecta,
      utilidadBruta: utilidadBruta,
      utilidadNeta: utilidadNeta,
      margenPorcentaje: margenPorcentaje,
      porcentajeMerma: porcentajeMerma,
      detallePorLote: detalles,
    );
  }
}
