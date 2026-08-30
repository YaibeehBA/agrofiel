import 'package:uuid/uuid.dart';
import 'package:agrofield_app/domain/entities/gasto.dart';
import 'package:agrofield_app/domain/repositories/repositorios_transaccionales.dart';
import 'package:agrofield_app/domain/value_objects/sync_metadata.dart';
import 'package:agrofield_app/domain/value_objects/enums.dart';
import 'package:agrofield_app/application/lotes/ajustar_cosecha.dart'
    show LoteCerradoException;
import 'package:agrofield_app/core/session/sesion_actual.dart';

const _uuid = Uuid();

/// NUEVO: no se permite anular un gasto de un lote ya cerrado (mismo
/// criterio que `AjustarCosecha`/`RegistrarVenta`/`RegistrarMerma`/
/// `AnularVenta` — un lote cerrado no se toca). `loteId` es opcional
/// porque un gasto puede ser de sector (sin lote asociado) — en ese caso
/// no hay nada que validar, la anulación procede directo.
class AnularGasto {
  final GastoRepository _repo;
  final LoteRepository _loteRepo;
  final SesionActual _sesion;
  AnularGasto(this._repo, this._loteRepo, this._sesion);

  Future<void> ejecutar({
    String? loteId,
    required String gastoId,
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
    final anulacion = AnulacionGasto(
      sync: SyncMetadata(
        id: _uuid.v4(),
        tenantId: _sesion.tenantId,
        creadoEn: ahora,
        actualizadoEn: ahora,
        dispositivoId: _sesion.dispositivoId,
      ),
      gastoId: gastoId,
      motivo: motivo,
      fecha: ahora,
    );
    await _repo.registrarAnulacion(anulacion);
  }
}