import '../entities/compra_cajas.dart';
import '../value_objects/dinero.dart';

class SaldoCompraCajas {
  final CompraCajas compra;
  final Dinero totalAbonado;
  final Dinero saldoPendiente;

  const SaldoCompraCajas({
    required this.compra,
    required this.totalAbonado,
    required this.saldoPendiente,
  });

  bool get estaSaldada => saldoPendiente.centavos == 0;
}

/// Deriva el saldo pendiente de una compra fiada — nunca se lee de un
/// campo guardado, siempre se calcula sobre los abonos existentes (mismo
/// principio que `CalculadoraInventarioCajas`).
class CalculadoraSaldoCompraCajas {
  SaldoCompraCajas calcular({
    required CompraCajas compra,
    required List<AbonoCompraCajas> abonos,
  }) {
    final totalAbonado = abonos.fold(Dinero.cero, (acc, a) => acc + a.monto);

    // Resta manual en centavos (no Dinero.-) por si algún abono excede el
    // total por error de captura — no debería pasar si la UI valida antes
    // de guardar, pero el cálculo no debe reventar si ya pasó.
    final saldoCentavos = compra.montoTotal.centavos - totalAbonado.centavos;

    return SaldoCompraCajas(
      compra: compra,
      totalAbonado: totalAbonado,
      saldoPendiente: Dinero.desdeCentavos(saldoCentavos < 0 ? 0 : saldoCentavos),
    );
  }
}
