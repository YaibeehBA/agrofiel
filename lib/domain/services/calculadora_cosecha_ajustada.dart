import '../entities/lote.dart';
import '../entities/ajuste_cosecha.dart';

/// Cantidad real cosechada de una clasificación, derivada del original más
/// sus ajustes posteriores — nunca se lee un solo campo editable (mismo
/// principio que el resto de los cálculos derivados de la app: stock de
/// cajas, saldo de compras fiadas, disponibilidad de venta).
class CantidadCosechaAjustada {
  final LoteClasificacion original;
  final int sumaAjustes;

  const CantidadCosechaAjustada({
    required this.original,
    required this.sumaAjustes,
  });

  int get cantidadReal => original.cantidadCajas.valor + sumaAjustes;

  /// Útil para la UI — mostrar un indicador visual solo cuando de verdad
  /// hubo una corrección, no en cada clasificación.
  bool get fueAjustada => sumaAjustes != 0;
}

class CalculadoraCosechaAjustada {
  /// Un mapa por `clasificacionId` — mismo patrón que
  /// `CalculadoraDisponibilidadLote.calcular()`.
  Map<String, CantidadCosechaAjustada> calcular({
    required List<LoteClasificacion> original,
    required List<AjusteCosecha> ajustes,
  }) {
    final sumaPorClasificacion = <String, int>{};
    for (final a in ajustes) {
      sumaPorClasificacion[a.clasificacionId] =
          (sumaPorClasificacion[a.clasificacionId] ?? 0) + a.diferenciaCajas;
    }

    return {
      for (final lc in original)
        lc.clasificacionId: CantidadCosechaAjustada(
          original: lc,
          sumaAjustes: sumaPorClasificacion[lc.clasificacionId] ?? 0,
        ),
    };
  }
}
