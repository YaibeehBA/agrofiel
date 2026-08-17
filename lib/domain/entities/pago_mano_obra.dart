import '../value_objects/sync_metadata.dart';
import '../value_objects/enums.dart';
import '../value_objects/dinero.dart';

/// `sectorId`/`loteId` opcionales, misma regla que Gasto.
/// `cantidad` son horas, tareas o jornales según `modalidad` — nunca una
/// tarifa fija asumida por el sistema (el productor decide cuánto paga).
/// Append-only real: `anulado` se calcula consultando la tabla separada
/// `anulaciones_pago_mano_obra` .
class PagoManoObra {
  final SyncMetadata sync;
  final String trabajadorId;
  final String actividadId;
  final String? sectorId;
  final String? loteId;
  final ModalidadPago modalidad;
  final double cantidad;
  final Dinero valorUnitario;
  final Dinero montoTotal;
  final DateTime fecha;
  final bool anulado;

  const PagoManoObra({
    required this.sync,
    required this.trabajadorId,
    required this.actividadId,
    this.sectorId,
    this.loteId,
    required this.modalidad,
    required this.cantidad,
    required this.valorUnitario,
    required this.montoTotal,
    required this.fecha,
    this.anulado = false,
  });

  bool get estaAnulado => anulado;
}

/// Registro de anulación de un pago de mano de obra — fila independiente,
/// nunca modifica el pago original.
class AnulacionPagoManoObra {
  final SyncMetadata sync;
  final String pagoId;
  final String? motivo;
  final DateTime fecha;

  const AnulacionPagoManoObra({
    required this.sync,
    required this.pagoId,
    this.motivo,
    required this.fecha,
  });
}
