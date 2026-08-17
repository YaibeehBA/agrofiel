import 'package:uuid/uuid.dart';
import 'package:agrofield_app/domain/entities/gasto.dart';
import 'package:agrofield_app/domain/repositories/repositorios_transaccionales.dart';
import 'package:agrofield_app/domain/value_objects/sync_metadata.dart';
import 'package:agrofield_app/domain/value_objects/dinero.dart';
import 'package:agrofield_app/core/session/sesion_actual.dart';

const _uuid = Uuid();

/// `sectorId`/`loteId` opcionales, no excluyentes 
/// (fumigación en un invernadero antes de que exista lote, gasto general
/// del negocio sin ninguno de los dos, etc.). No se valida aquí que sean
/// mutuamente excluyentes porque no lo son por diseño.
class RegistrarGasto {
  final GastoRepository _repo;
  final SesionActual _sesion;
  RegistrarGasto(this._repo, this._sesion);

  Future<Gasto> ejecutar({
    required String categoriaId,
    String? sectorId,
    String? loteId,
    String? descripcion,
    required double monto,
    required DateTime fecha,
  }) async {
    final ahora = DateTime.now();
    final gasto = Gasto(
      sync: SyncMetadata(
        id: _uuid.v4(),
        tenantId: _sesion.tenantId,
        creadoEn: ahora,
        actualizadoEn: ahora,
        dispositivoId: _sesion.dispositivoId,
      ),
      categoriaId: categoriaId,
      sectorId: sectorId,
      loteId: loteId,
      descripcion: descripcion,
      monto: Dinero.desdeDecimal(monto),
      fecha: fecha,
    );
    await _repo.registrarGasto(gasto);
    return gasto;
  }
}
