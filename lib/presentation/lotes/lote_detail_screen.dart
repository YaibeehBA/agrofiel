import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:agrofield_app/domain/value_objects/enums.dart';
import 'package:agrofield_app/domain/services/calculadora_rentabilidad_lote.dart';
import 'package:agrofield_app/application/lotes/cerrar_lote.dart';
import '../../core/theme/app_theme.dart';
import '../../core/di/providers.dart';
import '../../shared/formatters.dart';
import '../../shared/widgets/anillo_cosecha.dart';
import '../../shared/widgets/estados.dart';
import '../../shared/widgets/barra_acciones.dart';
import '../sectores/sectores_providers.dart';
import 'lotes_providers.dart';
import 'registrar_venta_screen.dart';
import 'registrar_merma_screen.dart';
import '../gastos/registrar_gasto_screen.dart';
import '../gastos/gastos_mano_obra_providers.dart';
import '../mano_obra/registrar_pago_mano_obra_screen.dart';
import 'package:agrofield_app/domain/entities/lote.dart';
import 'package:agrofield_app/domain/entities/venta.dart';
import 'package:agrofield_app/domain/entities/merma.dart';
import 'package:agrofield_app/domain/entities/gasto.dart';
import 'package:agrofield_app/domain/entities/pago_mano_obra.dart';

class LoteDetailScreen extends ConsumerWidget {
  final String loteId;
  final String sectorId;
  const LoteDetailScreen(
      {super.key, required this.loteId, required this.sectorId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loteAsync = ref.watch(loteDetalleProvider(loteId));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle del lote'),
        actions: [
          // "Cerrar lote" vive en el AppBar (no abajo, entre las secciones)
          // — es una acción de estado del lote, distinta de "registrar
          // algo", así que no comparte la barra de acciones de abajo.
          // Solo aparece si el lote sigue abierto.
          loteAsync.maybeWhen(
            data: (lote) => lote != null && lote.estado == EstadoLote.abierto
                ? _BotonCerrarLote(loteId: loteId, sectorId: sectorId)
                : const SizedBox.shrink(),
            orElse: () => const SizedBox.shrink(),
          ),
          const SizedBox(width: AppSpacing.sm),
        ],
      ),
      body: loteAsync.when(
        loading: () => const CargandoIndicador(),
        error: (_, _) => EstadoError(
          descripcion: 'No se pudo cargar el lote.',
          onReintentar: () => ref.invalidate(loteDetalleProvider(loteId)),
        ),
        data: (lote) {
          if (lote == null) {
            return const EstadoError(descripcion: 'Este lote ya no existe.');
          }

          final ventasAsync = ref.watch(ventasPorLoteProvider(loteId));
          final mermasAsync = ref.watch(mermasPorLoteProvider(loteId));
          final rentabilidadAsync = ref.watch(rentabilidadLoteProvider(loteId));
          final clasificacionesAsync =
              ref.watch(clasificacionesActivasProvider(sectorId));

          return RefreshIndicator(
            color: AppColors.primario,
            backgroundColor: AppColors.surface,
            onRefresh: () async {
              ref.invalidate(loteDetalleProvider(loteId));
              ref.invalidate(ventasPorLoteProvider(loteId));
              ref.invalidate(mermasPorLoteProvider(loteId));
              ref.invalidate(rentabilidadLoteProvider(loteId));
              ref.invalidate(gastosPorLoteProvider(loteId));
              ref.invalidate(pagosPorLoteProvider(loteId));
            },
            child: ListView(
              padding: const EdgeInsets.all(AppSpacing.md),
              children: [
                BarraAcciones(acciones: [
                  AccionBarra(
                    icono: CupertinoIcons.tag,
                    etiqueta: 'Registrar\nventa',
                    onTap: () {
                      Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => RegistrarVentaScreen(
                            loteId: loteId, sectorId: sectorId),
                      ));
                    },
                  ),
                  AccionBarra(
                    icono: CupertinoIcons.exclamationmark_triangle,
                    etiqueta: 'Registrar\nmerma',
                    color: AppColors.error,
                    onTap: () {
                      Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => RegistrarMermaScreen(
                            loteId: loteId, sectorId: sectorId),
                      ));
                    },
                  ),
                  AccionBarra(
                    icono: CupertinoIcons.money_dollar_circle,
                    etiqueta: 'Registrar\ngasto',
                    onTap: () {
                      Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => RegistrarGastoScreen(
                            sectorId: sectorId, loteId: loteId),
                      ));
                    },
                  ),
                  AccionBarra(
                    icono: CupertinoIcons.person_2,
                    etiqueta: 'Registrar\nmano de obra',
                    onTap: () {
                      Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => RegistrarPagoManoObraScreen(
                            sectorId: sectorId, loteId: loteId),
                      ));
                    },
                  ),
                ]),
                const SizedBox(height: AppSpacing.lg),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        formatearFecha(lote.fechaCosecha),
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                    ),
                    _ChipEstadoLote(estado: lote.estado),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                rentabilidadAsync.when(
                  loading: () => const Padding(
                    padding: EdgeInsets.symmetric(vertical: AppSpacing.xl),
                    child: CargandoIndicador(),
                  ),
                  error: (_, _) => EstadoError(
                    descripcion: 'No se pudo calcular la rentabilidad.',
                    onReintentar: () =>
                        ref.invalidate(rentabilidadLoteProvider(loteId)),
                  ),
                  data: (rentabilidad) => ventasAsync.when(
                    loading: () => const CargandoIndicador(),
                    error: (_, _) => const SizedBox.shrink(),
                    data: (ventas) => mermasAsync.when(
                      loading: () => const CargandoIndicador(),
                      error: (_, _) => const SizedBox.shrink(),
                      data: (mermas) => _RentabilidadCard(
                        cajasCosechadas: lote.cajasCosechadasTotal.valor,
                        cajasVendidas: ventas
                            .where((v) => !v.estaAnulada)
                            .fold(0, (acc, v) => acc + v.totalCajas.valor),
                        cajasMerma: mermas.fold(
                            0, (acc, m) => acc + m.cantidadCajas.valor),
                        rentabilidad: rentabilidad,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Text('Clasificaciones cosechadas',
                    style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: AppSpacing.sm),
                clasificacionesAsync.when(
                  loading: () => const CargandoIndicador(),
                  error: (_, _) => _ListaClasificaciones(
                    clasificaciones: lote.clasificaciones,
                    nombresPorId: const {},
                  ),
                  data: (todas) {
                    final nombresPorId = {
                      for (final c in todas) c.sync.id: c.nombre
                    };
                    return _ListaClasificaciones(
                      clasificaciones: lote.clasificaciones,
                      nombresPorId: nombresPorId,
                    );
                  },
                ),
                const SizedBox(height: AppSpacing.lg),
                Text('Ventas registradas',
                    style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: AppSpacing.sm),
                ventasAsync.when(
                  loading: () => const CargandoIndicador(),
                  error: (_, _) => const SizedBox.shrink(),
                  data: (ventas) => clasificacionesAsync.when(
                    loading: () => const CargandoIndicador(),
                    error: (_, _) => _ListaVentas(
                        ventas: ventas, nombresPorId: const {}),
                    data: (todas) => _ListaVentas(
                      ventas: ventas,
                      nombresPorId: {for (final c in todas) c.sync.id: c.nombre},
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Text('Mermas registradas',
                    style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: AppSpacing.sm),
                mermasAsync.when(
                  loading: () => const CargandoIndicador(),
                  error: (_, _) => const SizedBox.shrink(),
                  data: (mermas) => clasificacionesAsync.when(
                    loading: () => const CargandoIndicador(),
                    error: (_, _) => _ListaMermas(
                        mermas: mermas, nombresPorId: const {}),
                    data: (todas) => _ListaMermas(
                      mermas: mermas,
                      nombresPorId: {for (final c in todas) c.sync.id: c.nombre},
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),
                Text('Gastos del lote',
                    style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: AppSpacing.sm),
                Consumer(
                  builder: (context, ref, _) {
                    final gastosAsync = ref.watch(gastosPorLoteProvider(loteId));
                    return gastosAsync.when(
                      loading: () => const CargandoIndicador(),
                      error: (_, _) => const SizedBox.shrink(),
                      data: (gastos) => _ListaGastos(gastos: gastos),
                    );
                  },
                ),
                const SizedBox(height: AppSpacing.lg),
                Text('Mano de obra del lote',
                    style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: AppSpacing.sm),
                Consumer(
                  builder: (context, ref, _) {
                    final pagosAsync = ref.watch(pagosPorLoteProvider(loteId));
                    return pagosAsync.when(
                      loading: () => const CargandoIndicador(),
                      error: (_, _) => const SizedBox.shrink(),
                      data: (pagos) => _ListaPagos(pagos: pagos),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _ListaVentas extends StatelessWidget {
  final List<Venta> ventas;
  final Map<String, String> nombresPorId;
  const _ListaVentas({required this.ventas, required this.nombresPorId});

  @override
  Widget build(BuildContext context) {
    if (ventas.isEmpty) {
      return Text(
        'Sin ventas todavía.',
        style: Theme.of(context)
            .textTheme
            .bodyMedium
            ?.copyWith(color: AppColors.textoSecundario),
      );
    }
    return Column(
      children: ventas
          .map((v) => Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(formatearFecha(v.fecha),
                                style: Theme.of(context).textTheme.bodyLarge),
                          ),
                          if (v.estaAnulada)
                            const _EtiquetaAnulada()
                          else
                            Text(
                              formatearDinero(v.totalVenta),
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(color: AppColors.primario),
                            ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      ...v.detalles.map((d) => Padding(
                            padding: const EdgeInsets.only(top: 2),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  nombresPorId[d.clasificacionId] ??
                                      'Clasificación',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(color: AppColors.textoSecundario),
                                ),
                                Text(
                                  '${d.cantidadCajas.valor} cajas · ${formatearDinero(d.precioUnitario)}/caja',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(color: AppColors.textoSecundario),
                                ),
                              ],
                            ),
                          )),
                    ],
                  ),
                ),
              ))
          .toList(),
    );
  }
}

class _ListaMermas extends StatelessWidget {
  final List<Merma> mermas;
  final Map<String, String> nombresPorId;
  const _ListaMermas({required this.mermas, required this.nombresPorId});

  @override
  Widget build(BuildContext context) {
    if (mermas.isEmpty) {
      return Text(
        'Sin mermas registradas.',
        style: Theme.of(context)
            .textTheme
            .bodyMedium
            ?.copyWith(color: AppColors.textoSecundario),
      );
    }
    return Column(
      children: mermas
          .map((m) => Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              nombresPorId[m.clasificacionId] ?? 'Clasificación',
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                            Text(
                              formatearFecha(m.fecha),
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(color: AppColors.textoSecundario),
                            ),
                            if (m.motivo != null)
                              Text(
                                m.motivo!,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(color: AppColors.textoSecundario),
                              ),
                          ],
                        ),
                      ),
                      Text(
                        '${m.cantidadCajas.valor} cajas',
                        style: Theme.of(context)
                            .textTheme
                            .titleMedium
                            ?.copyWith(color: AppColors.error),
                      ),
                    ],
                  ),
                ),
              ))
          .toList(),
    );
  }
}

class _EtiquetaAnulada extends StatelessWidget {
  const _EtiquetaAnulada();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.textoSecundario.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(AppRadius.sm),
      ),
      child: Text('Anulada',
          style: Theme.of(context)
              .textTheme
              .labelSmall
              ?.copyWith(color: AppColors.textoSecundario)),
    );
  }
}

class _RentabilidadCard extends StatelessWidget {
  final int cajasCosechadas;
  final int cajasVendidas;
  final int cajasMerma;
  final RentabilidadLote rentabilidad;

  const _RentabilidadCard({
    required this.cajasCosechadas,
    required this.cajasVendidas,
    required this.cajasMerma,
    required this.rentabilidad,
  });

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
            Row(
              children: [
                AnilloCosecha(
                  tamano: 72,
                  cajasCosechadas: cajasCosechadas,
                  cajasVendidas: cajasVendidas,
                  cajasMerma: cajasMerma,
                  centro: Text('$cajasCosechadas',
                      style: Theme.of(context).textTheme.labelLarge),
                ),
                const SizedBox(width: AppSpacing.lg),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Utilidad neta',
                          style: Theme.of(context)
                              .textTheme
                              .labelSmall
                              ?.copyWith(color: AppColors.textoSecundario)),
                      Text(
                        formatearDineroDouble(rentabilidad.utilidadNeta),
                        style: Theme.of(context)
                            .textTheme
                            .displayMedium
                            ?.copyWith(color: color),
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
                  child: _Stat(
                      'Costo/caja',
                      formatearDineroDouble(rentabilidad.costoPorCaja),
                      AppColors.textoPrimario),
                ),
                Expanded(
                  child: _Stat('Margen',
                      formatearPorcentaje(rentabilidad.margenPorcentaje), color),
                ),
                Expanded(
                  child: _Stat(
                      'Merma',
                      formatearPorcentaje(rentabilidad.porcentajeMerma),
                      AppColors.error),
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

class _ListaClasificaciones extends StatelessWidget {
  final List<LoteClasificacion> clasificaciones;
  final Map<String, String> nombresPorId;

  const _ListaClasificaciones({
    required this.clasificaciones,
    required this.nombresPorId,
  });

  @override
  Widget build(BuildContext context) {
    if (clasificaciones.isEmpty) {
      return Text(
        'Sin detalle de clasificaciones.',
        style: Theme.of(context)
            .textTheme
            .bodyMedium
            ?.copyWith(color: AppColors.textoSecundario),
      );
    }
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          children: clasificaciones
              .map((c) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          nombresPorId[c.clasificacionId] ?? 'Clasificación',
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                        Text(
                          '${c.cantidadCajas.valor} cajas',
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

class _ChipEstadoLote extends StatelessWidget {
  final EstadoLote estado;
  const _ChipEstadoLote({required this.estado});

  @override
  Widget build(BuildContext context) {
    final cerrado = estado == EstadoLote.cerrado;
    final color = cerrado ? AppColors.textoSecundario : AppColors.advertencia;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(AppRadius.sm),
      ),
      child: Text(cerrado ? 'Cerrado' : 'Abierto',
          style: Theme.of(context).textTheme.labelSmall?.copyWith(color: color)),
    );
  }
}

class _BotonCerrarLote extends ConsumerStatefulWidget {
  final String loteId;
  final String sectorId;
  const _BotonCerrarLote({required this.loteId, required this.sectorId});

  @override
  ConsumerState<_BotonCerrarLote> createState() => _BotonCerrarLoteState();
}

class _BotonCerrarLoteState extends ConsumerState<_BotonCerrarLote> {
  bool _cerrando = false;

  Future<void> _cerrar() async {
    setState(() => _cerrando = true);
    try {
      await ref.read(cerrarLoteProvider).ejecutar(widget.loteId);
      ref.invalidate(loteDetalleProvider(widget.loteId));
      ref.invalidate(lotesPorSectorProvider(widget.sectorId));
      ref.invalidate(resumenSectorProvider(widget.sectorId));
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Lote cerrado')),
        );
      }
    } on LoteNoPuedeCerrarseException catch (e) {
      if (mounted) {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            backgroundColor: AppColors.surface,
            title: const Text('No se puede cerrar todavía'),
            content: Text(
                'Quedan ${e.cajasPendientes} cajas sin vender ni registrar como merma antes de poder cerrar este lote.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Entendido'),
              ),
            ],
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No se pudo cerrar el lote')),
        );
      }
    } finally {
      if (mounted) setState(() => _cerrando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: 'Cerrar lote',
      onPressed: _cerrando ? null : _cerrar,
      icon: _cerrando
          ? const SizedBox(
              width: 18,
              height: 18,
              child: CircularProgressIndicator(
                  strokeWidth: 2, color: AppColors.primario),
            )
          : const Icon(CupertinoIcons.checkmark_seal),
    );
  }
}

class _ListaGastos extends StatelessWidget {
  final List<Gasto> gastos;
  const _ListaGastos({required this.gastos});

  @override
  Widget build(BuildContext context) {
    if (gastos.isEmpty) {
      return Text(
        'Sin gastos asignados a este lote.',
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
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(g.descripcion ?? 'Gasto',
                                style: Theme.of(context).textTheme.bodyLarge),
                            Text(
                              formatearFecha(g.fecha),
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(color: AppColors.textoSecundario),
                            ),
                          ],
                        ),
                      ),
                      if (g.estaAnulado)
                        const _EtiquetaAnulada()
                      else
                        Text(formatearDinero(g.monto),
                            style: Theme.of(context).textTheme.titleMedium),
                    ],
                  ),
                ),
              ))
          .toList(),
    );
  }
}

class _ListaPagos extends StatelessWidget {
  final List<PagoManoObra> pagos;
  const _ListaPagos({required this.pagos});

  @override
  Widget build(BuildContext context) {
    if (pagos.isEmpty) {
      return Text(
        'Sin pagos de mano de obra asignados a este lote.',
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
                        child: Text(formatearFecha(p.fecha),
                            style: Theme.of(context).textTheme.bodyLarge),
                      ),
                      if (p.estaAnulado)
                        const _EtiquetaAnulada()
                      else
                        Text(formatearDinero(p.montoTotal),
                            style: Theme.of(context).textTheme.titleMedium),
                    ],
                  ),
                ),
              ))
          .toList(),
    );
  }
}
