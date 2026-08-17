import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:agrofield_app/application/reportes/generar_reporte_rentabilidad_periodo.dart';
import 'package:agrofield_app/application/reportes/generar_reporte_gastos_por_categoria.dart';
import '../../core/theme/app_theme.dart';
import '../../shared/formatters.dart';
import '../../shared/widgets/anillo_cosecha.dart';
import '../../shared/widgets/estados.dart';
import '../gastos/gastos_mano_obra_providers.dart';
import 'reportes_providers.dart';

class ReportesScreen extends ConsumerStatefulWidget {
  const ReportesScreen({super.key});

  @override
  ConsumerState<ReportesScreen> createState() => _ReportesScreenState();
}

class _ReportesScreenState extends ConsumerState<ReportesScreen> {
  late DateTime _desde;
  late DateTime _hasta;

  @override
  void initState() {
    super.initState();
    final ahora = DateTime.now();
    _desde = DateTime(ahora.year, ahora.month, 1); // inicio del mes actual
    _hasta = ahora;
  }

  Future<void> _elegirRango() async {
    final rango = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
      initialDateRange: DateTimeRange(start: _desde, end: _hasta),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: Theme.of(context)
              .colorScheme
              .copyWith(primary: AppColors.primario, surface: AppColors.surface),
        ),
        child: child!,
      ),
    );
    if (rango != null) {
      setState(() {
        _desde = rango.start;
        _hasta = rango.end;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final rango = (_desde, _hasta);
    final rentabilidadAsync = ref.watch(rentabilidadPeriodoProvider(rango));
    final gastosPorCategoriaAsync = ref.watch(gastosPorCategoriaPeriodoProvider(rango));
    final categoriasAsync = ref.watch(categoriasGastoActivasProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Reportes')),
      body: RefreshIndicator(
        color: AppColors.primario,
        backgroundColor: AppColors.surface,
        onRefresh: () async {
          ref.invalidate(rentabilidadPeriodoProvider(rango));
          ref.invalidate(gastosPorCategoriaPeriodoProvider(rango));
        },
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.md),
          children: [
            InkWell(
              borderRadius: BorderRadius.circular(AppRadius.sm),
              onTap: _elegirRango,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md, vertical: AppSpacing.md),
                decoration: BoxDecoration(
                  color: AppColors.surfaceElevada,
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                ),
                child: Row(
                  children: [
                    const Icon(CupertinoIcons.calendar,
                        size: 18, color: AppColors.textoSecundario),
                    const SizedBox(width: AppSpacing.sm),
                    Text(
                      '${formatearFechaCorta(_desde)} — ${formatearFechaCorta(_hasta)}',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const Spacer(),
                    const Icon(CupertinoIcons.chevron_down,
                        size: 16, color: AppColors.textoSecundario),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            rentabilidadAsync.when(
              loading: () => const Padding(
                padding: EdgeInsets.symmetric(vertical: AppSpacing.xxl),
                child: CargandoIndicador(),
              ),
              error: (_, _) => EstadoError(
                descripcion: 'No se pudo calcular la rentabilidad del período.',
                onReintentar: () =>
                    ref.invalidate(rentabilidadPeriodoProvider(rango)),
              ),
              data: (rentabilidad) => _ResumenPeriodoCard(rentabilidad: rentabilidad),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text('Gastos por categoría',
                style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: AppSpacing.sm),
            gastosPorCategoriaAsync.when(
              loading: () => const CargandoIndicador(),
              error: (_, _) => EstadoError(
                descripcion: 'No se pudo cargar el desglose de gastos.',
                onReintentar: () =>
                    ref.invalidate(gastosPorCategoriaPeriodoProvider(rango)),
              ),
              data: (totales) => categoriasAsync.when(
                loading: () => const CargandoIndicador(),
                error: (_, _) => const SizedBox.shrink(),
                data: (categorias) {
                  final nombresPorId = {
                    for (final c in categorias) c.sync.id: c.nombre
                  };
                  return _GastosPorCategoria(
                      totales: totales, nombresPorId: nombresPorId);
                },
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            rentabilidadAsync.maybeWhen(
              data: (rentabilidad) => rentabilidad.detallePorLote.isEmpty
                  ? const SizedBox.shrink()
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Desglose por lote',
                            style: Theme.of(context).textTheme.titleLarge),
                        const SizedBox(height: AppSpacing.sm),
                        ...rentabilidad.detallePorLote.map(
                          (d) => _FilaDetalleLote(detalle: d),
                        ),
                      ],
                    ),
              orElse: () => const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }
}

class _ResumenPeriodoCard extends StatelessWidget {
  final RentabilidadPeriodo rentabilidad;
  const _ResumenPeriodoCard({required this.rentabilidad});

  @override
  Widget build(BuildContext context) {
    final positiva = rentabilidad.utilidadNeta >= 0;
    final color = positiva ? AppColors.primario : AppColors.error;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Utilidad neta del período',
                style: Theme.of(context)
                    .textTheme
                    .labelSmall
                    ?.copyWith(color: AppColors.textoSecundario)),
            Text(
              formatearDineroDouble(rentabilidad.utilidadNeta),
              style: Theme.of(context)
                  .textTheme
                  .displayLarge
                  ?.copyWith(color: color),
            ),
            const SizedBox(height: AppSpacing.md),
            const Divider(),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Expanded(
                  child: _Stat('Ingresos', formatearDinero(rentabilidad.ingresos),
                      AppColors.primario),
                ),
                Expanded(
                  child: _Stat('Gastos', formatearDinero(rentabilidad.gastosDirectos),
                      AppColors.textoPrimario),
                ),
                Expanded(
                  child: _Stat('Mano de obra',
                      formatearDinero(rentabilidad.manoObraDirecta),
                      AppColors.textoPrimario),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Row(
              children: [
                Expanded(
                  child: _Stat('Margen',
                      formatearPorcentaje(rentabilidad.margenPorcentaje), color),
                ),
                Expanded(
                  child: _Stat('Merma',
                      formatearPorcentaje(rentabilidad.porcentajeMerma),
                      AppColors.error),
                ),
                Expanded(
                  child: _Stat('Lotes', '${rentabilidad.detallePorLote.length}',
                      AppColors.textoPrimario),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final String etiqueta;
  final String valor;
  final Color color;
  const _Stat(this.etiqueta, this.valor, this.color);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(etiqueta,
            style: Theme.of(context)
                .textTheme
                .labelSmall
                ?.copyWith(color: AppColors.textoSecundario)),
        const SizedBox(height: 2),
        Text(valor,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(color: color)),
      ],
    );
  }
}

class _GastosPorCategoria extends StatelessWidget {
  final List<TotalPorCategoria> totales;
  final Map<String, String> nombresPorId;

  const _GastosPorCategoria({required this.totales, required this.nombresPorId});

  @override
  Widget build(BuildContext context) {
    if (totales.isEmpty) {
      return Text(
        'Sin gastos registrados en este período.',
        style: Theme.of(context)
            .textTheme
            .bodyMedium
            ?.copyWith(color: AppColors.textoSecundario),
      );
    }
    final ordenados = [...totales]
      ..sort((a, b) => b.total.centavos.compareTo(a.total.centavos));

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          children: ordenados
              .map((t) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          nombresPorId[t.categoriaId] ?? 'Categoría',
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                        Text(
                          formatearDinero(t.total),
                          style: Theme.of(context)
                              .textTheme
                              .bodyLarge
                              ?.copyWith(fontWeight: FontWeight.w700),
                        ),
                      ],
                    ),
                  ))
              .toList(),
        ),
      ),
    );
  }
}

class _FilaDetalleLote extends StatelessWidget {
  final DetalleLotePeriodo detalle;
  const _FilaDetalleLote({required this.detalle});

  @override
  Widget build(BuildContext context) {
    final positiva = detalle.rentabilidad.utilidadNeta >= 0;
    final color = positiva ? AppColors.primario : AppColors.error;

    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          children: [
            AnilloCosecha(
              tamano: 40,
              cajasCosechadas: detalle.lote.cajasCosechadasTotal.valor,
              cajasVendidas: (detalle.lote.cajasCosechadasTotal.valor *
                      (1 - detalle.rentabilidad.porcentajeMerma / 100))
                  .round()
                  .clamp(0, detalle.lote.cajasCosechadasTotal.valor),
              cajasMerma: (detalle.lote.cajasCosechadasTotal.valor *
                      detalle.rentabilidad.porcentajeMerma /
                      100)
                  .round(),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                formatearFecha(detalle.lote.fechaCosecha),
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ),
            Text(
              formatearDineroDouble(detalle.rentabilidad.utilidadNeta),
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(color: color, fontWeight: FontWeight.w700),
            ),
          ],
        ),
      ),
    );
  }
}
