import '../value_objects/sync_metadata.dart';
import '../value_objects/enums.dart';

/// Evento inmutable del ledger de inventario de cajas  Solo se crea, nunca se edita.
/// `referenciaTipo`/`referenciaId` son trazabilidad opcional — nunca se usan
/// para calcular el stock (eso lo hace CalculadoraInventarioCajas sobre la
/// colección completa de movimientos).
class MovimientoCaja {
  final SyncMetadata sync;
  final TipoMovimientoCaja tipoMovimiento;
  final int cantidad;
  final DateTime fecha;
  final String? referenciaTipo; // 'lote' | 'venta' | 'merma'
  final String? referenciaId;

  const MovimientoCaja({
    required this.sync,
    required this.tipoMovimiento,
    required this.cantidad,
    required this.fecha,
    this.referenciaTipo,
    this.referenciaId,
  });
}
