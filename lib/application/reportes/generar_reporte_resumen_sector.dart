import 'package:agrofield_app/domain/repositories/repositorios_transaccionales.dart';
import 'package:agrofield_app/domain/services/calculadora_rentabilidad_lote.dart';
import 'package:agrofield_app/domain/value_objects/dinero.dart';
import 'package:agrofield_app/domain/value_objects/enums.dart';

/// Resumen de un invernadero (Sector) completo: agrega todos sus lotes
/// (abiertos y cerrados) más los gastos/pagos de mano de obra que quedaron
/// asignados al sector directamente, sin lote todavía (ej. fumigación antes
/// de cosechar — ver decisión confirmada en el plan desarrollo).
class ResumenSector {
  final int cantidadLotes;
  final int lotesAbiertos;
  final int lotesCerrados;
  final int totalCajasCosechadas;
  final Dinero ingresos;
  final Dinero gastosTotales; // gastos de lote + gastos de sector sin lote
  final Dinero manoObraTotal; // pagos de lote + pagos de sector sin lote
  final double utilidadNeta; // puede ser negativa 
  final double porcentajeMerma;

  const ResumenSector({
    required this.cantidadLotes,
    required this.lotesAbiertos,
    required this.lotesCerrados,
    required this.totalCajasCosechadas,
    required this.ingresos,
    required this.gastosTotales,
    required this.manoObraTotal,
    required this.utilidadNeta,
    required this.porcentajeMerma,
  });
}

/// DECISIÓN DE DISEÑO para evitar doble conteo: un gasto/pago puede tener
/// `sectorId` y `loteId` seteados a la vez (el schema lo permite, aunque no
/// es el uso típico). Si aquí se sumaran TODOS los gastos por sector más
/// TODOS los gastos por lote, uno que tuviera ambos campos se contaría dos
/// veces. Por eso los gastos/pagos "de sector" que se agregan aquí se
/// filtran a `loteId == null` — los que ya tienen lote se cuentan una sola
/// vez, dentro del cálculo por lote.
class GenerarReporteResumenSector {
  final LoteRepository _loteRepo;
  final VentaRepository _ventaRepo;
  final GastoRepository _gastoRepo;
  final PagoManoObraRepository _pagoRepo;
  final MermaRepository _mermaRepo;
  final CalculadoraRentabilidadLote _calculadora;

  GenerarReporteResumenSector(
    this._loteRepo,
    this._ventaRepo,
    this._gastoRepo,
    this._pagoRepo,
    this._mermaRepo, {
    CalculadoraRentabilidadLote? calculadora,
  }) : _calculadora = calculadora ?? CalculadoraRentabilidadLote();

  Future<ResumenSector> ejecutar(String sectorId) async {
    final lotes = await _loteRepo.obtenerPorSector(sectorId);

    var ingresos = Dinero.cero;
    var gastosDeLotes = Dinero.cero;
    var manoObraDeLotes = Dinero.cero;
    var totalCajasCosechadas = 0;
    var totalCajasMerma = 0;
    var lotesAbiertos = 0;
    var lotesCerrados = 0;

    for (final lote in lotes) {
      if (lote.estado == EstadoLote.abierto) {
        lotesAbiertos++;
      } else {
        lotesCerrados++;
      }
      totalCajasCosechadas += lote.cajasCosechadasTotal.valor;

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

      ingresos = ingresos + rentabilidad.ingresos;
      gastosDeLotes = gastosDeLotes + rentabilidad.gastosDirectos;
      manoObraDeLotes = manoObraDeLotes + rentabilidad.manoObraDirecta;
      totalCajasMerma +=
          mermas.fold(0, (acc, m) => acc + m.cantidadCajas.valor);
    }

    // Gastos/pagos del sector SIN lote todavía (fumigación pre-cosecha, etc.)
    final gastosDeSector = (await _gastoRepo.obtenerPorSector(sectorId))
        .where((g) => !g.estaAnulado && g.loteId == null);
    final pagosDeSector = (await _pagoRepo.obtenerPorSector(sectorId))
        .where((p) => !p.estaAnulado && p.loteId == null);

    final gastosDeSectorTotal =
        gastosDeSector.fold(Dinero.cero, (acc, g) => acc + g.monto);
    final manoObraDeSectorTotal =
        pagosDeSector.fold(Dinero.cero, (acc, p) => acc + p.montoTotal);

    final gastosTotales = gastosDeLotes + gastosDeSectorTotal;
    final manoObraTotal = manoObraDeLotes + manoObraDeSectorTotal;

    final utilidadNeta =
        (ingresos.centavos - gastosTotales.centavos - manoObraTotal.centavos) /
            100;

    final porcentajeMerma = totalCajasCosechadas > 0
        ? (totalCajasMerma / totalCajasCosechadas) * 100
        : 0.0;

    return ResumenSector(
      cantidadLotes: lotes.length,
      lotesAbiertos: lotesAbiertos,
      lotesCerrados: lotesCerrados,
      totalCajasCosechadas: totalCajasCosechadas,
      ingresos: ingresos,
      gastosTotales: gastosTotales,
      manoObraTotal: manoObraTotal,
      utilidadNeta: utilidadNeta,
      porcentajeMerma: porcentajeMerma,
    );
  }
}
