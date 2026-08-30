import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_theme.dart';
import '../../core/di/providers.dart';
import '../../data/remote/supabase_client_provider.dart';
import '../sectores/sectores_list_screen.dart';
import '../sectores/sectores_providers.dart';
import '../inventario_cajas/inventario_cajas_screen.dart';
import '../inventario_cajas/inventario_cajas_providers.dart';
import '../reportes/reportes_screen.dart';
import '../reportes/reportes_providers.dart';
import '../gastos/gastos_mano_obra_providers.dart';
import '../configuracion/configuracion_screen.dart';

/// Navegación principal de la app — 3 pestañas fijas. Cada pantalla vive
/// en un `IndexedStack` (no se reconstruye al cambiar de pestaña, mantiene
/// su estado/scroll). Si en el futuro se agrega una 4ta sección de nivel
/// superior, se agrega aquí — las pantallas individuales (Sector, Lote,
/// etc.) siguen navegando con `Navigator.push` normal como hasta ahora,
/// esto solo resuelve el nivel más alto.
///
/// TAMBIÉN es donde se enciende el motor de sincronización — hasta ahora
/// `connectivitySyncTriggerProvider` estaba construido pero nadie lo leía,
/// así que Riverpod nunca lo inicializaba (un provider que nadie observa
/// nunca corre). Solo llega aquí después de pasar por `AuthGate`, así que
/// ya hay sesión real y `SesionActualSupabase.tenantId` resuelve sin
/// lanzar — es el lugar correcto para arrancarlo, no antes.
class MainShell extends ConsumerStatefulWidget {
  const MainShell({super.key});

  @override
  ConsumerState<MainShell> createState() => _MainShellState();
}

class _MainShellState extends ConsumerState<MainShell> {
  int _indice = 0;

  static const _pantallas = [
    SectoresListScreen(),
    InventarioCajasScreen(),
    ReportesScreen(),
    ConfiguracionScreen(),
  ];

  @override
  void initState() {
    super.initState();
    // Instanciar el provider ya dispara `trigger.iniciar()` dentro de su
    // propio `create` (ver connectivitySyncTriggerProvider) — de ahí en
    // adelante, cualquier cambio de sin-red→con-red sincroniza solo.
    ref.read(connectivitySyncTriggerProvider);
    _sincronizarInicial();
  }

  /// `IndexedStack` monta las 3 pestañas de una vez (no solo la que se ve),
  /// así que `SectoresListScreen`/`InventarioCajasScreen`/`ReportesScreen`
  /// ya piden sus datos locales apenas se construye `MainShell` — mientras
  /// `sincronizar()` (pull) todavía sigue en vuelo. Como esos providers no
  /// saben que el pull está en curso, resuelven contra la base local que
  /// tengan EN ESE MOMENTO (vacía si la app se acaba de reinstalar) y se
  /// quedan con ese resultado cacheado, sin refrescarse solos cuando el
  /// pull termine unos segundos después. Por eso hace falta esperar el
  /// sync y luego invalidar explícitamente lo que ya se haya cacheado en
  /// falso — si no, el usuario ve la app "vacía" hasta que cierra sesión y
  /// vuelve a entrar (momento en que `MainShell` se reconstruye de cero y
  /// la base local ya tiene los datos de la sesión anterior).
  ///
  /// `rentabilidadPeriodoProvider`/`gastosPorCategoriaPeriodoProvider` son
  /// `.family` con parámetro `(DateTime, DateTime)` — no hay un solo ID
  /// fijo que invalidar (el rango cambia según cuándo se abra la app), así
  /// que se invalida la FAMILIA completa (`ref.invalidate(miFamily)` sin
  /// argumento invalida todas las instancias ya creadas de esa familia).
  Future<void> _sincronizarInicial() async {
    await ref.read(syncEngineProvider).sincronizar();
    if (!mounted) return;
    ref.invalidate(sectoresActivosProvider);
    ref.invalidate(inventarioCajasProvider);
    ref.invalidate(rentabilidadPeriodoProvider);
    ref.invalidate(gastosPorCategoriaPeriodoProvider);
    ref.invalidate(categoriasGastoActivasProvider);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _indice, children: _pantallas),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _indice,
        onDestinationSelected: (i) => setState(() => _indice = i),
        backgroundColor: AppColors.surface,
        indicatorColor: AppColors.primarioContenedor,
        destinations: const [
          NavigationDestination(
            icon: Icon(CupertinoIcons.square_grid_2x2_fill),
            selectedIcon: Icon(CupertinoIcons.square_grid_2x2_fill),
            label: 'Invernaderos',
          ),
          NavigationDestination(
            icon: Icon(CupertinoIcons.cube_box),
            selectedIcon: Icon(CupertinoIcons.cube_box_fill),
            label: 'Inventario',
          ),
          NavigationDestination(
            icon: Icon(CupertinoIcons.chart_bar),
            selectedIcon: Icon(CupertinoIcons.chart_bar_fill),
            label: 'Reportes',
          ),
          NavigationDestination(
            icon: Icon(CupertinoIcons.gear),
            selectedIcon: Icon(CupertinoIcons.gear_solid),
            label: 'Configuración',
          ),
        ],
      ),
    );
  }
}

/// Botón de cerrar sesión — se usa desde `SectoresListScreen` (AppBar).
/// Vive aquí porque `AuthGate` reacciona solo a `signOut()`: no hace falta
/// navegar manualmente, el stream de auth se encarga.
Future<void> cerrarSesion(BuildContext context) async {
  final confirmado = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      backgroundColor: AppColors.surface,
      title: const Text('Cerrar sesión'),
      content: const Text('¿Seguro que quieres salir de tu cuenta?'),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar')),
        TextButton(
          onPressed: () => Navigator.pop(context, true),
          child: const Text('Cerrar sesión'),
        ),
      ],
    ),
  );
  if (confirmado == true) {
    await supabaseClient.auth.signOut();
  }
}
