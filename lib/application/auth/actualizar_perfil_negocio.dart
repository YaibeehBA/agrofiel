import 'package:agrofield_app/domain/entities/catalogos.dart';
import 'package:agrofield_app/domain/repositories/perfil_negocio_repository.dart';

/// Actualiza el nombre del negocio desde `ConfiguracionScreen`. Recibe el
/// `perfilActual` completo (no solo el id) para preservar `creadoEn` tal
/// cual — solo cambian `nombreNegocio` y `actualizadoEn`. Mismo principio
/// que `RegistrarPerfilNegocio`: el `id` sigue siendo el `tenantId`, ya
/// resuelto por quien haya cargado `perfilActual` (ver
/// `resolverPerfilNegocioProvider`), así que este caso de uso no necesita
/// tocar `SesionActual` directamente.
class ActualizarPerfilNegocio {
  final PerfilNegocioRepository _repo;
  ActualizarPerfilNegocio(this._repo);

  Future<void> ejecutar({
    required PerfilNegocio perfilActual,
    required String nuevoNombreNegocio,
  }) async {
    final actualizado = PerfilNegocio(
      id: perfilActual.id,
      nombreNegocio: nuevoNombreNegocio,
      creadoEn: perfilActual.creadoEn,
      actualizadoEn: DateTime.now(),
    );
    await _repo.actualizar(actualizado);
  }
}