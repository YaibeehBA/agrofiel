import 'package:uuid/uuid.dart';
import 'package:agrofield_app/domain/entities/venta.dart';
import 'package:agrofield_app/domain/repositories/repositorios_transaccionales.dart';
import 'package:agrofield_app/domain/value_objects/sync_metadata.dart';
import 'package:agrofield_app/domain/value_objects/enums.dart';
import 'package:agrofield_app/application/lotes/ajustar_cosecha.dart'
    show LoteCerradoException;
import 'package:agrofield_app/core/session/sesion_actual.dart';

const _uuid = Uuid();

/// Inserta un registro en `anulaciones_venta` — la venta original nunca se
/// toca (decisión confirmada:  tabla separada).
///
/// DECISIÓN DEFINITIVA (no revisar sin aprobación explícita del usuario):
/// esto NO revierte el MovimientoCaja `retorno_venta` correspondiente.
/// Anular una venta es una corrección administrativa/contable de un
/// registro mal hecho — la caja físicamente ya volvió al productor cuando
/// se hizo la venta, y anular el papeleo no deshace ese hecho físico. Si en
/// el futuro aparece un caso real donde sí deba revertirse el movimiento de
/// caja (ej. venta anulada porque el cliente nunca recibió ni devolvió
/// nada), es un caso de negocio distinto y requiere su propio tipo de
/// movimiento — no reutilizar este caso de uso para eso sin antes definir
/// esa regla explícitamente.
///
/// NUEVO: no se permite anular una venta de un lote ya cerrado (mismo
/// criterio que `AjustarCosecha`/`RegistrarVenta`/`RegistrarMerma` — un
/// lote cerrado no se toca). Requiere `loteId` explícito porque
/// `VentaRepository` no expone un `obtenerPorId(ventaId)` — el llamador
/// (la UI) ya conoce el lote, así que se lo pasa directo en vez de hacer
/// una consulta extra para descubrirlo.
class AnularVenta {
  final VentaRepository _repo;
  final LoteRepository _loteRepo;
  final SesionActual _sesion;
  AnularVenta(this._repo, this._loteRepo, this._sesion);

  Future<void> ejecutar({
    required String loteId,
    required String ventaId,
    String? motivo,
  }) async {
    final lote = await _loteRepo.obtenerPorId(loteId);
    if (lote == null) {
      throw ArgumentError('Lote no encontrado: $loteId');
    }
    if (lote.estado == EstadoLote.cerrado) {
      throw LoteCerradoException();
    }

    final ahora = DateTime.now();
    final anulacion = AnulacionVenta(
      sync: SyncMetadata(
        id: _uuid.v4(),
        tenantId: _sesion.tenantId,
        creadoEn: ahora,
        actualizadoEn: ahora,
        dispositivoId: _sesion.dispositivoId,
      ),
      ventaId: ventaId,
      motivo: motivo,
      fecha: ahora,
    );
    await _repo.registrarAnulacion(anulacion);
  }
}