import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../../core/theme/app_theme.dart';
import '../sectores/sectores_list_screen.dart';
import '../inventario_cajas/inventario_cajas_screen.dart';
import '../reportes/reportes_screen.dart';

/// Navegación principal de la app — 3 pestañas fijas. Cada pantalla vive
/// en un `IndexedStack` (no se reconstruye al cambiar de pestaña, mantiene
/// su estado/scroll). Si en el futuro se agrega una 4ta sección de nivel
/// superior, se agrega aquí — las pantallas individuales (Sector, Lote,
/// etc.) siguen navegando con `Navigator.push` normal como hasta ahora,
/// esto solo resuelve el nivel más alto.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _indice = 0;

  static const _pantallas = [
    SectoresListScreen(),
    InventarioCajasScreen(),
    ReportesScreen(),
  ];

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
            icon: Icon(CupertinoIcons.square_grid_2x2),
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
        ],
      ),
    );
  }
}
