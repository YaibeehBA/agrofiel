import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_theme.dart';
import '../../core/di/providers.dart';
import '../../shared/widgets/estados.dart';
import '../shell/main_shell.dart';
import 'sectores_providers.dart';
import 'sector_detail_screen.dart';
import 'widgets/sector_card.dart';
import 'widgets/crear_sector_sheet.dart';

class SectoresListScreen extends ConsumerWidget {
  const SectoresListScreen({super.key});

  Future<void> _eliminarSector(
    BuildContext context,
    WidgetRef ref,
    String sectorId,
    String nombreSector,
  ) async {
    try {
      await ref.read(eliminarSectorProvider).ejecutar(sectorId);
      ref.invalidate(sectoresActivosProvider);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('"$nombreSector" eliminado')),
        );
      }
    } catch (e) {
      // El item ya se quitó visualmente por el swipe — si falla, se
      // refresca la lista para que vuelva a aparecer (evita que quede
      // "eliminado" solo en pantalla sin haberse guardado de verdad).
      ref.invalidate(sectoresActivosProvider);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text('No se pudo eliminar el invernadero.')),
        );
      }
    }
  }

  Future<bool> _confirmarEliminacion(
    BuildContext context,
    String nombreSector,
  ) async {
    final confirmado = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: const Text('Eliminar invernadero'),
        content: Text(
          '¿Seguro que quieres eliminar "$nombreSector"? '
          'El historial de sus lotes se conserva — solo el invernadero '
          'deja de aparecer en tu lista.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Eliminar',
                style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );
    return confirmado ?? false;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sectoresAsync = ref.watch(sectoresActivosProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis invernaderos'),
        actions: [
          IconButton(
            icon: const Icon(CupertinoIcons.add_circled_solid),
            tooltip: 'Nuevo invernadero',
            onPressed: () => mostrarCrearSectorSheet(context, ref),
          ),
          IconButton(
            icon: const Icon(CupertinoIcons.square_arrow_right),
            tooltip: 'Cerrar sesión',
            onPressed: () => cerrarSesion(context),
          ),
          const SizedBox(width: AppSpacing.sm),
        ],
      ),
      body: sectoresAsync.when(
        loading: () => const CargandoIndicador(),
        error: (error, _) => EstadoError(
          descripcion: 'No se pudieron cargar tus invernaderos.',
          onReintentar: () => ref.invalidate(sectoresActivosProvider),
        ),
        data: (sectores) {
          if (sectores.isEmpty) {
            return EstadoVacio(
              icono: CupertinoIcons.tree,
              titulo: 'Todavía no tienes invernaderos',
              descripcion:
                  'Crea tu primer invernadero para empezar a registrar cosechas, ventas y gastos.',
              textoAccion: 'Crear invernadero',
              onAccion: () => mostrarCrearSectorSheet(context, ref),
            );
          }

          return RefreshIndicator(
            color: AppColors.primario,
            backgroundColor: AppColors.surface,
            onRefresh: () async => ref.invalidate(sectoresActivosProvider),
            child: ListView.separated(
              padding: const EdgeInsets.all(AppSpacing.md),
              itemCount: sectores.length,
              separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
              itemBuilder: (context, index) {
                final sector = sectores[index];
                return Dismissible(
                  key: ValueKey(sector.sync.id),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    alignment: Alignment.centerRight,
                    padding:
                        const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                    decoration: BoxDecoration(
                      color: AppColors.error,
                      borderRadius: BorderRadius.circular(AppRadius.md),
                    ),
                    child: const Icon(CupertinoIcons.trash,
                        color: Colors.white),
                  ),
                  confirmDismiss: (_) =>
                      _confirmarEliminacion(context, sector.nombre),
                  onDismissed: (_) => _eliminarSector(
                      context, ref, sector.sync.id, sector.nombre),
                  child: SectorCard(
                    sector: sector,
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => SectorDetailScreen(sector: sector),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}