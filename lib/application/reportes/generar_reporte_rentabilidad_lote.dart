import 'package:agrofield_app/domain/repositories/repositorios_transaccionales.dart';
import 'package:agrofield_app/domain/services/calculadora_rentabilidad_lote.dart';

class LoteNoEncontradoException implements Exception {
  final String loteId;
  LoteNoEncontradoException(this.loteId);
  @override
  String toString() => 'Lote no encontrado: $loteId';
}

/// Junta los 4 repositorios necesarios (Lote, Venta, Gasto, PagoManoObra,
/// Merma) y delega el cálculo a `CalculadoraRentabilidadLote` este
/// caso de uso solo orquesta lecturas, no tiene lógica de negocio propia.
class GenerarReporteRentabilidadLote {
  final LoteRepository _loteRepo;
  final VentaRepository _ventaRepo;
  final GastoRepository _gastoRepo;
  final PagoManoObraRepository _pagoRepo;
  final MermaRepository _mermaRepo;
  final CalculadoraRentabilidadLote _calculadora;

  GenerarReporteRentabilidadLote(
    this._loteRepo,
    this._ventaRepo,
    this._gastoRepo,
    this._pagoRepo,
    this._mermaRepo, {
    CalculadoraRentabilidadLote? calculadora,
  }) : _calculadora = calculadora ?? CalculadoraRentabilidadLote();

  Future<RentabilidadLote> ejecutar(String loteId) async {
    final lote = await _loteRepo.obtenerPorId(loteId);
    if (lote == null) throw LoteNoEncontradoException(loteId);

    final ventas = await _ventaRepo.obtenerPorLote(loteId);
    final gastos = await _gastoRepo.obtenerPorLote(loteId);
    final pagos = await _pagoRepo.obtenerPorLote(loteId);
    final mermas = await _mermaRepo.obtenerPorLote(loteId);

    return _calculadora.calcular(
      ventas: ventas,
      gastos: gastos,
      pagos: pagos,
      mermas: mermas,
      cajasCosechadasTotal: lote.cajasCosechadasTotal.valor,
    );
  }
}
