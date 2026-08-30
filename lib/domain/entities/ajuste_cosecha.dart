import '../value_objects/sync_metadata.dart';

/// Corrección de la cantidad cosechada de una clasificación, DESPUÉS de
/// que el lote ya fue registrado. Evento inmutable del ledger — solo se
/// inserta, nunca se edita ni se anula (si el ajuste en sí estuvo mal, se
/// corrige con OTRO ajuste que compense la diferencia, mismo principio que
/// el resto del ledger de la app: movimientos_caja, abonos_compra_cajas).
///
/// La cantidad REAL cosechada de una clasificación en un lote se deriva
/// sumando `LoteClasificacion.cantidadCajas` (el original, nunca se toca)
/// más todos sus AjusteCosecha — ver
/// `domain/services/calculadora_cosecha_ajustada.dart`.
class AjusteCosecha {
  final SyncMetadata sync;
  final String loteId;
  final String clasificacionId;

  /// Positivo si se cosechó más de lo registrado originalmente, negativo
  /// si se cosechó menos. Nunca cero (un ajuste que no ajusta nada no
  /// tiene sentido — se valida en el caso de uso, no aquí).
  final int diferenciaCajas;

  final String? motivo;
  final DateTime fecha;

  const AjusteCosecha({
    required this.sync,
    required this.loteId,
    required this.clasificacionId,
    required this.diferenciaCajas,
    this.motivo,
    required this.fecha,
  });
}
