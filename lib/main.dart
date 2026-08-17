import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'core/theme/app_theme.dart';
import 'presentation/shell/main_shell.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: '.env');
  await initializeDateFormatting('es'); // formatearFecha (shared/formatters.dart) usa locale es

  await Supabase.initialize(
    url: dotenv.env['SUPABASE_URL']!,
    publishableKey: dotenv.env['SUPABASE_ANON_KEY']!,
  );

  // NOTA: falta el wiring de SesionActualSupabase + dispositivoId real (ver
  // comentario en lib/core/session/sesion_actual_supabase.dart) — pendiente
  // hasta que exista la pantalla de login. Por ahora `sesionActualProvider`
  // usa `SesionActualFake` (lib/core/di/providers.dart), así que toda
  // escritura local queda con el mismo tenant_id de prueba.

  runApp(const ProviderScope(child: AgrofieldApp()));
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
      home: const MainShell(),
    );
  }
}
