import '../entities/movimiento_caja.dart';
import '../value_objects/enums.dart';

/// Puro cálculo sobre eventos — sin estado propio, sin acceso a
/// repositorios. Replica en Dart exactamente la vista SQL
/// `inventario_cajas_resumen`, para
/// poder mostrar el mismo resultado offline sin depender de Postgres.
///
/// Sin reparación (decisión confirmada): `cajasDanadas` es un descarte
/// PERMANENTE — no hay forma de que una caja dañada vuelva a disponibles.
class ResumenInventarioCajas {
  final int cajasDisponibles;
  final int cajasOcupadas;
  final int cajasDanadas;

  const ResumenInventarioCajas({
    required this.cajasDisponibles,
    required this.cajasOcupadas,
    required this.cajasDanadas,
  });
}

class CalculadoraInventarioCajas {
  ResumenInventarioCajas calcular(List<MovimientoCaja> movimientos) {
    int suma(Set<TipoMovimientoCaja> tipos) => movimientos
        .where((m) => tipos.contains(m.tipoMovimiento))
        .fold(0, (acc, m) => acc + m.cantidad);

    // Un ajuste de cosecha que AUMENTA cantidad se comporta como una
    // salida adicional de cajas (mismo efecto que salidaCosecha: se
    // cosecharon más cajas de las registradas originalmente, así que más
    // cajas están ocupadas y menos disponibles). Un ajuste que DISMINUYE
    // se comporta como un retorno (mismo efecto que retornoVenta/
    // retornoMerma) — ver domain/entities/ajuste_cosecha.dart.
    final disponibles = suma({
          TipoMovimientoCaja.entradaCompra,
          TipoMovimientoCaja.retornoVenta,
          TipoMovimientoCaja.retornoMerma,
          TipoMovimientoCaja.ajusteCosechaDisminucion,
        }) -
        suma({
          TipoMovimientoCaja.salidaCosecha,
          TipoMovimientoCaja.danada,
          TipoMovimientoCaja.ajusteCosechaAumento,
        });

    final ocupadas = suma({
          TipoMovimientoCaja.salidaCosecha,
          TipoMovimientoCaja.ajusteCosechaAumento,
        }) -
        suma({
          TipoMovimientoCaja.retornoVenta,
          TipoMovimientoCaja.retornoMerma,
          TipoMovimientoCaja.ajusteCosechaDisminucion,
        });

    final danadas = suma({TipoMovimientoCaja.danada});

    return ResumenInventarioCajas(
      cajasDisponibles: disponibles,
      cajasOcupadas: ocupadas,
      cajasDanadas: danadas,
    );
  }
}
