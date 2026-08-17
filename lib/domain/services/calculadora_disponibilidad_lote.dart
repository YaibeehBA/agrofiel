import '../entities/lote.dart';
import '../entities/venta.dart';
import '../entities/merma.dart';

/// Disponible = cosechadas - vendidas (no anuladas) - merma, por
/// clasificación. Es lo que impide vender más cajas de una clasificación
/// de las que realmente quedan en el lote — sin esto, nada evita que
/// `cajas_cosechadas = vendidas + merma` (invariante de cierre)
/// se rompa por sobreventa.
class DisponibilidadClasificacion {
  final String clasificacionId;
  final int cosechadas;
  final int vendidas;
  final int merma;

  const DisponibilidadClasificacion({
    required this.clasificacionId,
    required this.cosechadas,
    required this.vendidas,
    required this.merma,
  });

  int get disponibles => cosechadas - vendidas - merma;
}

class CalculadoraDisponibilidadLote {
  /// Un mapa por `clasificacionId` — más simple de consultar puntualmente
  /// (ej. "¿cuánto queda de Primera?") que una lista.
  Map<String, DisponibilidadClasificacion> calcular({
    required List<LoteClasificacion> cosechado,
    required List<Venta> ventas,
    required List<Merma> mermas,
  }) {
    final resultado = <String, DisponibilidadClasificacion>{};

    for (final c in cosechado) {
      final vendidas = ventas
          .where((v) => !v.estaAnulada)
          .expand((v) => v.detalles)
          .where((d) => d.clasificacionId == c.clasificacionId)
          .fold(0, (acc, d) => acc + d.cantidadCajas.valor);

      final merma = mermas
          .where((m) => m.clasificacionId == c.clasificacionId)
          .fold(0, (acc, m) => acc + m.cantidadCajas.valor);

      resultado[c.clasificacionId] = DisponibilidadClasificacion(
        clasificacionId: c.clasificacionId,
        cosechadas: c.cantidadCajas.valor,
        vendidas: vendidas,
        merma: merma,
      );
    }

    return resultado;
  }
}

/// Se lanza cuando se pide más cajas de una clasificación de las que
/// realmente quedan disponibles en el lote (cosechadas - vendidas - merma).
/// Compartida por RegistrarVenta y RegistrarMerma — ambas comparten la
/// misma invariante de disponibilidad, solo cambia quién la dispara.
class CantidadExcedeDisponibleException implements Exception {
  final String clasificacionId;
  final int solicitado;
  final int disponible;
  CantidadExcedeDisponibleException({
    required this.clasificacionId,
    required this.solicitado,
    required this.disponible,
  });

  @override
  String toString() =>
      'Pediste $solicitado cajas pero solo quedan $disponible disponibles.';
}