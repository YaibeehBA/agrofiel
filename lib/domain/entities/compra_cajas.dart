import '../value_objects/sync_metadata.dart';
import '../value_objects/enums.dart';
import '../value_objects/dinero.dart';

/// Una compra de cajas fiada (deuda con el proveedor). El saldo pendiente
/// NUNCA se guarda aquí como campo propio — se deriva restando la suma de
/// `AbonoCompraCajas` al `montoTotal` (mismo principio de ledger inmutable
/// que `movimientos_caja`). Por eso
/// esta entidad no tiene un campo `saldoPendiente` ni `pagado` — ver
/// `CalculadoraSaldoCompraCajas` en domain/services.
class CompraCajas {
  final SyncMetadata sync;
  final int cantidadCajas;
  final TipoCajaCompra tipoCaja;
  final Dinero montoTotal;
  final DateTime fecha;

  const CompraCajas({
    required this.sync,
    required this.cantidadCajas,
    required this.tipoCaja,
    required this.montoTotal,
    required this.fecha,
  });
}

/// Abono a una compra — append-only, como toda tabla financiera en esta
/// app (ver decisión confirmada: opción 1, ledger separado en vez de
/// UPDATE). No existe "anular un abono": si se registró mal, se corrige
/// operativamente fuera del sistema por ahora (no se pidió esa regla).
class AbonoCompraCajas {
  final SyncMetadata sync;
  final String compraCajasId;
  final Dinero monto;
  final DateTime fecha;
  final String? nota;

  const AbonoCompraCajas({
    required this.sync,
    required this.compraCajasId,
    required this.monto,
    required this.fecha,
    this.nota,
  });
}
