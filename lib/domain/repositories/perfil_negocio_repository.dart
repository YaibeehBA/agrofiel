import '../entities/catalogos.dart';

/// `PerfilNegocio` no pasa por el outbox (no tiene columnas de sync, ver
/// nota en la entidad) — `crear()`/`actualizar()` escriben directo a
/// Supabase y espejan en local, en la misma llamada.
abstract interface class PerfilNegocioRepository {
  Future<void> crear(PerfilNegocio perfil);

  /// Actualiza un perfil ya existente (ej. cambiar `nombreNegocio` desde
  /// Configuración). Mismo mecanismo de escritura que `crear()`: upsert
  /// directo a Supabase + espejo local, sin outbox.
  Future<void> actualizar(PerfilNegocio perfil);

  Future<PerfilNegocio?> obtenerLocal(String id);

  /// Lectura directa a Supabase (sin pasar por el motor de sync) — para el
  /// caso borde de un usuario que confirmó su correo y hace login por
  /// primera vez: el perfil ya existe remoto (se intentó crear en el
  /// signup, pero no había sesión activa todavía) pero nunca llegó al
  /// dispositivo local. Ver `AuthGate` (presentation).
  Future<PerfilNegocio?> obtenerRemoto(String id);
}