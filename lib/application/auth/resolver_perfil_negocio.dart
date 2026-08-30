import 'package:agrofield_app/domain/entities/catalogos.dart';
import 'package:agrofield_app/domain/repositories/perfil_negocio_repository.dart';
import 'package:agrofield_app/core/session/sesion_actual.dart';

/// Devuelve `null` únicamente cuando el usuario está autenticado pero
/// nunca completó la creación de su negocio (ej. confirmó el correo y
/// nunca volvió a terminar el registro) — `AuthGate` interpreta ese `null`
/// como "mostrar CompletarPerfilScreen".
class ResolverPerfilNegocio {
  final PerfilNegocioRepository _repo;
  final SesionActual _sesion;
  ResolverPerfilNegocio(this._repo, this._sesion);

  Future<PerfilNegocio?> ejecutar() async {
    final id = _sesion.tenantId;
    final local = await _repo.obtenerLocal(id);
    if (local != null) return local;
    return _repo.obtenerRemoto(id);
  }
}
