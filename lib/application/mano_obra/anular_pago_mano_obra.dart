import 'package:uuid/uuid.dart';
import 'package:agrofield_app/domain/entities/pago_mano_obra.dart';
import 'package:agrofield_app/domain/repositories/repositorios_transaccionales.dart';
import 'package:agrofield_app/domain/value_objects/sync_metadata.dart';
import 'package:agrofield_app/core/session/sesion_actual.dart';

const _uuid = Uuid();

class AnularPagoManoObra {
  final PagoManoObraRepository _repo;
  final SesionActual _sesion;
  AnularPagoManoObra(this._repo, this._sesion);

  Future<void> ejecutar({required String pagoId, String? motivo}) async {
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
