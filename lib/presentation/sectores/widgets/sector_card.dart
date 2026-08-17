import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:agrofield_app/domain/entities/catalogos.dart';
import 'package:agrofield_app/application/reportes/generar_reporte_resumen_sector.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/formatters.dart';
import '../../../shared/widgets/anillo_cosecha.dart';
import '../sectores_providers.dart';

class SectorCard extends ConsumerWidget {
  final Sector sector;
  final VoidCallback onTap;

  const SectorCard({super.key, required this.sector, required this.onTap});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final resumenAsync = ref.watch(resumenSectorProvider(sector.sync.id));

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.md),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              resumenAsync.when(
                loading: () => const SizedBox(
                  width: 64,
                  height: 64,
                  child: Center(
                    child: SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColors.textoSecundario,
                      ),
                    ),
                  ),
                ),
                error: (_, _) => const SizedBox(
                  width: 64,
                  height: 64,
                  child: Icon(CupertinoIcons.exclamationmark_circle,
                      color: AppColors.error, size: 22),
                ),
                data: (resumen) => AnilloCosecha(
                  cajasCosechadas: resumen.totalCajasCosechadas,
                  cajasVendidas: resumen.totalCajasCosechadas > 0
                      // aproximación visual: lo que no es merma ni queda
                      // pendiente se asume vendido, suficiente para el
                      // vistazo rápido de la tarjeta (el detalle exacto
                      // vive en la pantalla de detalle).
                      ? (resumen.totalCajasCosechadas -
                              (resumen.porcentajeMerma *
                                      resumen.totalCajasCosechadas /
                                      100)
                                  .round())
                          .clamp(0, resumen.totalCajasCosechadas)
                      : 0,
                  cajasMerma: (resumen.porcentajeMerma *
                          resumen.totalCajasCosechadas /
                          100)
                      .round(),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      sector.nombre,
                      style: Theme.of(context).textTheme.titleMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    resumenAsync.when(
                      loading: () => Text(
                        'Calculando...',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.textoSecundario),
                      ),
                      error: (_, _) => Text(
                        'No se pudo calcular',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.error),
                      ),
                      data: (resumen) => _ResumenLinea(resumen: resumen),
                    ),
                  ],
                ),
              ),
              const Icon(CupertinoIcons.chevron_forward,
                  size: 18, color: AppColors.textoSecundario),
            ],
          ),
        ),
      ),
    );
  }
}

class _ResumenLinea extends StatelessWidget {
  final ResumenSector resumen;
  const _ResumenLinea({required this.resumen});

  @override
  Widget build(BuildContext context) {
    final utilidad = resumen.utilidadNeta;
    final positiva = utilidad >= 0;
    final color = positiva ? AppColors.primario : AppColors.error;

    return Row(
      children: [
        Icon(
          positiva ? CupertinoIcons.arrow_up_right : CupertinoIcons.arrow_down_right,
          size: 14,
          color: color,
        ),
        const SizedBox(width: 4),
        Text(
          formatearDineroDouble(utilidad),
          style: Theme.of(context)
              .textTheme
              .bodyMedium
              ?.copyWith(color: color, fontWeight: FontWeight.w700),
        ),
        const SizedBox(width: AppSpacing.sm),
        Text(
          '· ${resumen.cantidadLotes} lote${resumen.cantidadLotes == 1 ? '' : 's'}',
          style: Theme.of(context)
              .textTheme
              .bodyMedium
              ?.copyWith(color: AppColors.textoSecundario),
        ),
      ],
    );
  }
}