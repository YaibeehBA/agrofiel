import 'package:uuid/uuid.dart';
import 'package:agrofield_app/domain/entities/pago_mano_obra.dart';
import 'package:agrofield_app/domain/repositories/repositorios_transaccionales.dart';
import 'package:agrofield_app/domain/value_objects/sync_metadata.dart';
import 'package:agrofield_app/domain/value_objects/enums.dart';
import 'package:agrofield_app/domain/value_objects/dinero.dart';
import 'package:agrofield_app/core/session/sesion_actual.dart';

const _uuid = Uuid();

/// `cantidad` y `valorUnitario` los decide el productor en cada registro —
/// el sistema NUNCA asume una tarifa fija (regla de negocio explícita).
/// `montoTotal` se calcula aquí, no se confía al input directo del usuario,
/// para evitar inconsistencias entre cantidad × valor y el total mostrado.
class RegistrarPagoManoObra {
  final PagoManoObraRepository _repo;
  final SesionActual _sesion;
  RegistrarPagoManoObra(this._repo, this._sesion);

  Future<PagoManoObra> ejecutar({
    required String trabajadorId,
    required String actividadId,
    String? sectorId,
    String? loteId,
    required ModalidadPago modalidad,
    required double cantidad,
    required double valorUnitario,
    required DateTime fecha,
  }) async {
    final ahora = DateTime.now();
    final valorUnitarioDinero = Dinero.desdeDecimal(valorUnitario);
    final montoTotal =
        Dinero.desdeDecimal(valorUnitario * cantidad);

    final pago = PagoManoObra(
      sync: SyncMetadata(
        id: _uuid.v4(),
        tenantId: _sesion.tenantId,
        creadoEn: ahora,
        actualizadoEn: ahora,
        dispositivoId: _sesion.dispositivoId,
      ),
      trabajadorId: trabajadorId,
      actividadId: actividadId,
      sectorId: sectorId,
      loteId: loteId,
      modalidad: modalidad,
      cantidad: cantidad,
      valorUnitario: valorUnitarioDinero,
      montoTotal: montoTotal,
      fecha: fecha,
    );
    await _repo.registrarPago(pago);
    return pago;
  }
}
