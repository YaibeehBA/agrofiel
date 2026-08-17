import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:agrofield_app/domain/entities/catalogos.dart';
import 'package:agrofield_app/domain/entities/lote.dart';
import 'package:agrofield_app/domain/value_objects/enums.dart';
import 'package:agrofield_app/application/reportes/generar_reporte_resumen_sector.dart';
import '../../core/theme/app_theme.dart';
import '../../shared/formatters.dart';
import '../../shared/widgets/anillo_cosecha.dart';
import '../../shared/widgets/estados.dart';
import '../../shared/widgets/barra_acciones.dart';
import '../lotes/registrar_cosecha_screen.dart';
import '../lotes/lote_detail_screen.dart';
import '../gastos/registrar_gasto_screen.dart';
import '../gastos/gastos_mano_obra_providers.dart';
import '../mano_obra/registrar_pago_mano_obra_screen.dart';
import 'sectores_providers.dart';

class SectorDetailScreen extends ConsumerWidget {
  final Sector sector;
  const SectorDetailScreen({super.key, required this.sector});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final resumenAsync = ref.watch(resumenSectorProvider(sector.sync.id));
    final lotesAsync = ref.watch(lotesPorSectorProvider(sector.sync.id));

    return Scaffold(
      appBar: AppBar(title: Text(sector.nombre)),
      body: RefreshIndicator(
        color: AppColors.primario,
        backgroundColor: AppColors.surface,
        onRefresh: () async {
          ref.invalidate(resumenSectorProvider(sector.sync.id));
          ref.invalidate(lotesPorSectorProvider(sector.sync.id));
          ref.invalidate(gastosPorSectorProvider(sector.sync.id));
          ref.invalidate(pagosPorSectorProvider(sector.sync.id));
        },
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.md),
          children: [
            BarraAcciones(acciones: [
              AccionBarra(
                icono: CupertinoIcons.add_circled_solid,
                etiqueta: 'Registrar\ncosecha',
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) =>
                          RegistrarCosechaScreen(sectorId: sector.sync.id),
                    ),
                  );
                },
              ),
              AccionBarra(
                icono: CupertinoIcons.money_dollar_circle,
                etiqueta: 'Registrar\ngasto',
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) =>
                          RegistrarGastoScreen(sectorId: sector.sync.id),
                    ),
                  );
                },
              ),
              AccionBarra(
                icono: CupertinoIcons.person_2,
                etiqueta: 'Registrar\nmano de obra',
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) =>
                          RegistrarPagoManoObraScreen(sectorId: sector.sync.id),
                    ),
                  );
                },
              ),
            ]),
            const SizedBox(height: AppSpacing.lg),
            resumenAsync.when(
              loading: () => const Padding(
                padding: EdgeInsets.symmetric(vertical: AppSpacing.xxl),
                child: CargandoIndicador(),
              ),
              error: (_, _) => EstadoError(
                descripcion: 'No se pudo calcular el resumen de este invernadero.',
                onReintentar: () =>
                    ref.invalidate(resumenSectorProvider(sector.sync.id)),
              ),
              data: (resumen) => _ResumenCard(resumen: resumen),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text('Lotes', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: AppSpacing.sm),
            lotesAsync.when(
              loading: () => const Padding(
                padding: EdgeInsets.symmetric(vertical: AppSpacing.xl),
                child: CargandoIndicador(),
              ),
              error: (_, _) => EstadoError(
                descripcion: 'No se pudieron cargar los lotes.',
                onReintentar: () =>
                    ref.invalidate(lotesPorSectorProvider(sector.sync.id)),
              ),
              data: (lotes) {
                if (lotes.isEmpty) {
                  return EstadoVacio(
                    icono: CupertinoIcons.square_stack_3d_up,
                    titulo: 'Sin cosechas todavía',
                    descripcion:
                        'Cuando registres tu primera cosecha en este invernadero, aparecerá aquí como un lote.',
                  );
                }
                return Column(
                  children: lotes
                      .map((lote) => Padding(
                            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                            child: _LoteRow(
                              lote: lote,
                              onTap: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) => LoteDetailScreen(
                                      loteId: lote.sync.id,
                                      sectorId: sector.sync.id,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ))
                      .toList(),
                );
              },
            ),
            const SizedBox(height: AppSpacing.lg),
            Text('Gastos del invernadero (sin lote)',
                style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: AppSpacing.sm),
            Consumer(
              builder: (context, ref, _) {
                final gastosAsync = ref.watch(gastosPorSectorProvider(sector.sync.id));
                return gastosAsync.when(
                  loading: () => const CargandoIndicador(),
                  error: (_, _) => const SizedBox.shrink(),
                  data: (gastos) {
                    if (gastos.isEmpty) {
                      return Text(
                        'Sin gastos registrados a nivel de invernadero.',
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(color: AppColors.textoSecundario),
                      );
                    }
                    return Column(
                      children: gastos
                          .map((g) => Card(
                                margin: const EdgeInsets.only(bottom: AppSpacing.sm),
                                child: Padding(
                                  padding: const EdgeInsets.all(AppSpacing.md),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              g.descripcion ?? 'Gasto',
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodyLarge,
                                            ),
                                            Text(
                                              formatearFecha(g.fecha),
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodyMedium
                                                  ?.copyWith(
                                                      color: AppColors
                                                          .textoSecundario),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Text(
                                        formatearDinero(g.monto),
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium,
                                      ),
                                    ],
                                  ),
                                ),
                              ))
                          .toList(),
                    );
                  },
                );
              },
            ),
            const SizedBox(height: AppSpacing.lg),
            Text('Mano de obra del invernadero (sin lote)',
                style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: AppSpacing.sm),
            Consumer(
              builder: (context, ref, _) {
                final pagosAsync = ref.watch(pagosPorSectorProvider(sector.sync.id));
                return pagosAsync.when(
                  loading: () => const CargandoIndicador(),
                  error: (_, _) => const SizedBox.shrink(),
                  data: (pagos) {
                    if (pagos.isEmpty) {
                      return Text(
                        'Sin pagos de mano de obra a nivel de invernadero.',
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(color: AppColors.textoSecundario),
                      );
                    }
                    return Column(
                      children: pagos
                          .map((p) => Card(
                                margin: const EdgeInsets.only(bottom: AppSpacing.sm),
                                child: Padding(
                                  padding: const EdgeInsets.all(AppSpacing.md),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          formatearFecha(p.fecha),
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyLarge,
                                        ),
                                      ),
                                      Text(
                                        formatearDinero(p.montoTotal),
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium,
                                      ),
                                    ],
                                  ),
                                ),
                              ))
                          .toList(),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _ResumenCard extends StatelessWidget {
  final ResumenSector resumen;
  const _ResumenCard({required this.resumen});

  @override
  Widget build(BuildContext context) {
    final positiva = resumen.utilidadNeta >= 0;
    final colorUtilidad = positiva ? AppColors.primario : AppColors.error;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                AnilloCosecha(
                  tamano: 72,
                  cajasCosechadas: resumen.totalCajasCosechadas,
                  cajasVendidas: (resumen.totalCajasCosechadas *
                          (1 - resumen.porcentajeMerma / 100))
                      .round()
                      .clamp(0, resumen.totalCajasCosechadas),
                  cajasMerma: (resumen.totalCajasCosechadas *
                          resumen.porcentajeMerma /
                          100)
                      .round(),
                  centro: Text(
                    '${resumen.totalCajasCosechadas}',
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                ),
                const SizedBox(width: AppSpacing.lg),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Utilidad neta',
                        style: Theme.of(context)
                            .textTheme
                            .labelSmall
                            ?.copyWith(color: AppColors.textoSecundario),
                      ),
                      Text(
                        formatearDineroDouble(resumen.utilidadNeta),
                        style: Theme.of(context)
                            .textTheme
                            .displayMedium
                            ?.copyWith(color: colorUtilidad),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            const Divider(),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Expanded(
                  child: _Estadistica(
                    etiqueta: 'Ingresos',
                    valor: formatearDinero(resumen.ingresos),
                    color: AppColors.primario,
                  ),
                ),
                Expanded(
                  child: _Estadistica(
                    etiqueta: 'Gastos',
                    valor: formatearDinero(resumen.gastosTotales),
                    color: AppColors.textoPrimario,
                  ),
                ),
                Expanded(
                  child: _Estadistica(
                    etiqueta: 'Mano de obra',
                    valor: formatearDinero(resumen.manoObraTotal),
                    color: AppColors.textoPrimario,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Expanded(
                  child: _Estadistica(
                    etiqueta: 'Lotes abiertos',
                    valor: '${resumen.lotesAbiertos}',
                    color: AppColors.advertencia,
                  ),
                ),
                Expanded(
                  child: _Estadistica(
                    etiqueta: 'Lotes cerrados',
                    valor: '${resumen.lotesCerrados}',
                    color: AppColors.textoSecundario,
                  ),
                ),
                Expanded(
                  child: _Estadistica(
                    etiqueta: 'Merma',
                    valor: formatearPorcentaje(resumen.porcentajeMerma),
                    color: AppColors.error,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Estadistica extends StatelessWidget {
  final String etiqueta;
  final String valor;
  final Color color;
  const _Estadistica(
      {required this.etiqueta, required this.valor, required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          etiqueta,
          style: Theme.of(context)
              .textTheme
              .labelSmall
              ?.copyWith(color: AppColors.textoSecundario),
        ),
        const SizedBox(height: 2),
        Text(
          valor,
          style: Theme.of(context)
              .textTheme
              .titleMedium
              ?.copyWith(color: color),
        ),
      ],
    );
  }
}

class _LoteRow extends StatelessWidget {
  final Lote lote;
  final VoidCallback onTap;
  const _LoteRow({required this.lote, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final cerrado = lote.estado == EstadoLote.cerrado;

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.md),
        onTap: onTap,
        child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          children: [
            AnilloCosecha(
              tamano: 44,
              cajasCosechadas: lote.cajasCosechadasTotal.valor,
              // Sin datos de venta/merma cargados en esta lista liviana
              // (evita N+1 de ventas/mermas por lote solo para el listado);
              // el detalle exacto vive en la pantalla de detalle de lote.
              cajasVendidas: 0,
              cajasMerma: 0,
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    formatearFecha(lote.fechaCosecha),
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${lote.cajasCosechadasTotal.valor} cajas cosechadas',
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(color: AppColors.textoSecundario),
                  ),
                ],
              ),
            ),
            _ChipEstado(cerrado: cerrado),
            const SizedBox(width: AppSpacing.xs),
            const Icon(CupertinoIcons.chevron_forward,
                size: 16, color: AppColors.textoSecundario),
          ],
        ),
        ),
      ),
    );
  }
}

class _ChipEstado extends StatelessWidget {
  final bool cerrado;
  const _ChipEstado({required this.cerrado});

  @override
  Widget build(BuildContext context) {
    final color = cerrado ? AppColors.textoSecundario : AppColors.advertencia;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(AppRadius.sm),
      ),
      child: Text(
        cerrado ? 'Cerrado' : 'Abierto',
        style: Theme.of(context)
            .textTheme
            .labelSmall
            ?.copyWith(color: color),
      ),
    );
  }
}
