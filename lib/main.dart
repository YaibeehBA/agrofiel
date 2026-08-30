import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'core/theme/app_theme.dart';
import 'core/di/providers.dart';
import 'core/session/sesion_actual_supabase.dart';
import 'core/session/dispositivo_id_provider.dart';
import 'data/remote/supabase_client_provider.dart';
import 'presentation/auth/auth_gate.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: '.env');
  await initializeDateFormatting('es'); // formatearFecha (shared/formatters.dart) usa locale es

  await Supabase.initialize(
    url: dotenv.env['SUPABASE_URL']!,
    publishableKey: dotenv.env['SUPABASE_ANON_KEY']!,
  );

  // `dispositivoId` se resuelve una sola vez, antes de runApp, porque
  // `SesionActual.dispositivoId` es un getter síncrono — no se puede
  // resolver de forma async dentro del árbol de providers sin convertir
  // TODOS los providers que dependen de sesionActualProvider en
  // FutureProvider, que sería un cambio enorme para algo que solo hace
  // falta calcular una vez al arrancar.
  final dispositivoId = await obtenerOCrearDispositivoId();

  runApp(
    ProviderScope(
      overrides: [
        sesionActualProvider.overrideWithValue(
          SesionActualSupabase(supabaseClient, dispositivoId: dispositivoId),
        ),
      ],
      child: const AgrofieldApp(),
    ),
  );
}

class AgrofieldApp extends StatelessWidget {
  const AgrofieldApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AgroField',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.oscuro,
      darkTheme: AppTheme.oscuro,
      themeMode: ThemeMode.dark,
      home: const AuthGate(),
    );
  }
}
