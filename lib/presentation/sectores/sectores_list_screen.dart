import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_theme.dart';
import '../../shared/widgets/estados.dart';
import 'sectores_providers.dart';
import 'sector_detail_screen.dart';
import 'widgets/sector_card.dart';
import 'widgets/crear_sector_sheet.dart';

class SectoresListScreen extends ConsumerWidget {
  const SectoresListScreen({super.key});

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
                return SectorCard(
                  sector: sector,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => SectorDetailScreen(sector: sector),
                      ),
                    );
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}
