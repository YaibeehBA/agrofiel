import '../value_objects/sync_metadata.dart';
import '../value_objects/cantidad_cajas.dart';
import '../value_objects/dinero.dart';

/// Append-only real: esta fila NUNCA se actualiza, ni siquiera para marcar
/// una anulación. `anulada` no es una columna propia — el repositorio la
/// calcula consultando la tabla separada `anulaciones_venta` .
class Venta {
  final SyncMetadata sync;
  final String loteId;
  final String? clienteId;
  final DateTime fecha;
  final bool anulada;
  final List<VentaDetalle> detalles;

  const Venta({
    required this.sync,
    required this.loteId,
    this.clienteId,
    required this.fecha,
    this.anulada = false,
    this.detalles = const [],
  });

  bool get estaAnulada => anulada;

  Dinero get totalVenta =>
      detalles.fold(Dinero.cero, (acc, d) => acc + d.subtotal);

  CantidadCajas get totalCajas => detalles.fold(
      CantidadCajas.cero, (acc, d) => acc + d.cantidadCajas);
}

/// Registro de anulación de una venta — fila independiente, nunca modifica
/// la venta original.
class AnulacionVenta {
  final SyncMetadata sync;
  final String ventaId;
  final String? motivo;
  final DateTime fecha;

  const AnulacionVenta({
    required this.sync,
    required this.ventaId,
    this.motivo,
    required this.fecha,
  });
}

class VentaDetalle {
  final SyncMetadata sync;
  final String ventaId;
  final String clasificacionId;
  final CantidadCajas cantidadCajas;
  final Dinero precioUnitario;
  final Dinero subtotal;

  const VentaDetalle({
    required this.sync,
    required this.ventaId,
    required this.clasificacionId,
    required this.cantidadCajas,
    required this.precioUnitario,
    required this.subtotal,
  });
}
