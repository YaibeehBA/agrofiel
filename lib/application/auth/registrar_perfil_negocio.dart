import 'package:agrofield_app/domain/entities/catalogos.dart';
import 'package:agrofield_app/domain/repositories/perfil_negocio_repository.dart';
import 'package:agrofield_app/core/session/sesion_actual.dart';

/// Se llama justo después de un signUp exitoso (cuando ya existe sesión
/// activa, por eso `_sesion.tenantId` resuelve sin lanzar). `id` del
/// perfil = `tenantId` = `auth.uid()`, mismo principio que toda la app.
class RegistrarPerfilNegocio {
  final PerfilNegocioRepository _repo;
  final SesionActual _sesion;
  RegistrarPerfilNegocio(this._repo, this._sesion);

  Future<void> ejecutar({required String nombreNegocio}) async {
    final ahora = DateTime.now();
    final perfil = PerfilNegocio(
      id: _sesion.tenantId,
      nombreNegocio: nombreNegocio,
      creadoEn: ahora,
      actualizadoEn: ahora,
    );
    await _repo.crear(perfil);
  }
}
