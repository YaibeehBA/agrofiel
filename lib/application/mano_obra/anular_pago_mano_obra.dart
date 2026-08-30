import 'package:uuid/uuid.dart';
import 'package:agrofield_app/domain/entities/pago_mano_obra.dart';
import 'package:agrofield_app/domain/repositories/repositorios_transaccionales.dart';
import 'package:agrofield_app/domain/value_objects/sync_metadata.dart';
import 'package:agrofield_app/domain/value_objects/enums.dart';
import 'package:agrofield_app/application/lotes/ajustar_cosecha.dart'
    show LoteCerradoException;
import 'package:agrofield_app/core/session/sesion_actual.dart';

const _uuid = Uuid();

/// NUEVO: no se permite anular un pago de mano de obra de un lote ya
/// cerrado (mismo criterio que `AjustarCosecha`/`RegistrarVenta`/
/// `RegistrarMerma`/`AnularVenta`/`AnularGasto` — un lote cerrado no se
/// toca). `loteId` es opcional porque un pago puede ser de sector (sin
/// lote asociado) — en ese caso no hay nada que validar, la anulación
/// procede directo.
class AnularPagoManoObra {
  final PagoManoObraRepository _repo;
  final LoteRepository _loteRepo;
  final SesionActual _sesion;
  AnularPagoManoObra(this._repo, this._loteRepo, this._sesion);

  Future<void> ejecutar({
    String? loteId,
    required String pagoId,
    String? motivo,
  }) async {
    if (loteId != null) {
      final lote = await _loteRepo.obtenerPorId(loteId);
      if (lote == null) {
        throw ArgumentError('Lote no encontrado: $loteId');
      }
      if (lote.estado == EstadoLote.cerrado) {
        throw LoteCerradoException();
      }
    }

    final ahora = DateTime.now();
    final anulacion = AnulacionPagoManoObra(
      sync: SyncMetadata(
        id: _uuid.v4(),
        tenantId: _sesion.tenantId,
        creadoEn: ahora,
        actualizadoEn: ahora,
        dispositivoId: _sesion.dispositivoId,
      ),
      pagoId: pagoId,
      motivo: motivo,
      fecha: ahora,
    );
    await _repo.registrarAnulacion(anulacion);
  }
}