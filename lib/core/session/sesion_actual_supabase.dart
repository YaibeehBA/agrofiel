import 'package:supabase_flutter/supabase_flutter.dart';
import 'sesion_actual.dart';

/// Implementación real que reemplaza a `SesionActualFake`  una vez
/// conectado Supabase Auth. `dispositivoId` se recibe ya resuelto por
/// constructor (no se lee de SharedPreferences aquí) porque `SesionActual`
/// expone getters síncronos — la resolución async de
/// `obtenerOCrearDispositivoId()` debe ocurrir una sola vez al arrancar la
/// app (ver ejemplo de wiring en el comentario de `main.dart` más abajo) y
/// el resultado se inyecta aquí ya resuelto.
///
/// `tenantId` SÍ se lee en vivo de `auth.currentUser` en cada acceso (no se
/// cachea) porque la sesión puede cambiar durante la vida de la app (login/
/// logout) y las instancias de caso de uso normalmente se crean una sola
/// vez en el árbol de Riverpod.
class SesionActualSupabase implements SesionActual {
  final SupabaseClient _client;
  @override
  final String? dispositivoId;

  SesionActualSupabase(this._client, {required this.dispositivoId});

  @override
  String get tenantId {
    final usuario = _client.auth.currentUser;
    if (usuario == null) {
      throw StateError(
          'No hay sesión activa: el usuario no ha iniciado sesión en Supabase Auth.');
    }
    return usuario.id;
  }
}

/*
Wiring esperado en main.dart, DESPUÉS de Supabase.initialize(...):

  final dispositivoId = await obtenerOCrearDispositivoId();
  final sesion = SesionActualSupabase(supabaseClient, dispositivoId: dispositivoId);

  runApp(
    ProviderScope(
      overrides: [
        sesionActualProvider.overrideWithValue(sesion), // 
      ],
      child: const MyApp(),
    ),
  );

El provider de Riverpod (`sesionActualProvider`) se define recién en la
 (presentation), cuando se arma el árbol de dependencias completo —
aquí solo queda lista la implementación que ese provider va a envolver.
*/
