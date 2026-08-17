import '../value_objects/sync_metadata.dart';
import '../value_objects/cantidad_cajas.dart';

/// Producto perdido dentro de un lote. La caja física NO se destruye aquí
/// — su retorno al inventario se registra como un MovimientoCaja
/// independiente (tipo retorno_merma), no como parte de este agregado.
class Merma {
  final SyncMetadata sync;
  final String loteId;
  final String clasificacionId;
  final CantidadCajas cantidadCajas;
  final String? motivo;
  final DateTime fecha;

  const Merma({
    required this.sync,
    required this.loteId,
    required this.clasificacionId,
    required this.cantidadCajas,
    this.motivo,
    required this.fecha,
  });
}
