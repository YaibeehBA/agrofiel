/// Abstrae de dónde salen `tenantId` (Supabase Auth, `auth.uid()`) y
/// `dispositivoId` (identificador estable del equipo) para que los casos de
/// uso de `application/` no reciban estos datos como parámetro en cada
/// llamada ni sepan de Supabase/`device_info` directamente.
///
/// Vive en `core/` (no en `domain/`) porque no es una regla de negocio — es
/// contexto de ejecución de la app. `application` sí puede depender de
/// `core`, igual que ya depende de `domain`.
///
/// La implementación real (Supabase Auth + un paquete de device id). 
/// Mientras tanto, usar `SesionActualFake` para
/// pruebas y para poder compilar/probar  sin depender de Supabase.
abstract interface class SesionActual {
  String get tenantId;
  String? get dispositivoId;
}
