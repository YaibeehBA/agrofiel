import 'sesion_actual.dart';

/// Implementación fija para pruebas unitarias y para desarrollar/compilar
/// sin depender todavía de Supabase Auth. NO usar en
/// producción reemplazar por la implementación real en que lee
/// `Supabase.instance.client.auth.currentUser!.id` como `tenantId`.
class SesionActualFake implements SesionActual {
  @override
  final String tenantId;
  @override
  final String? dispositivoId;

  const SesionActualFake({
    this.tenantId = 'tenant-fake-para-pruebas',
    this.dispositivoId = 'dispositivo-fake',
  });
}
