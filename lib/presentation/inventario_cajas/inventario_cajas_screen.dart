import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:agrofield_app/domain/entities/movimiento_caja.dart';
import 'package:agrofield_app/domain/entities/compra_cajas.dart';
import 'package:agrofield_app/domain/services/calculadora_saldo_compra_cajas.dart';
import 'package:agrofield_app/application/inventario_cajas/casos_uso_abono_compra_cajas.dart';
import 'package:agrofield_app/domain/value_objects/enums.dart';
import '../../core/theme/app_theme.dart';
import '../../core/di/providers.dart';
import '../../shared/formatters.dart';
import '../../shared/widgets/estados.dart';
import '../../shared/widgets/lista_paginada.dart';
import 'inventario_cajas_providers.dart';
import 'registrar_compra_cajas_screen.dart';

class InventarioCajasScreen extends ConsumerStatefulWidget {
  const InventarioCajasScreen({super.key});

  @override
  ConsumerState<InventarioCajasScreen> createState() =>
      _InventarioCajasScreenState();
}

class _InventarioCajasScreenState extends ConsumerState<InventarioCajasScreen> {
  // Cambiar estos valores fuerza a las `ListaPaginada` correspondientes a
  // recrearse y recargar desde cero (ver shared/widgets/lista_paginada.dart).
  int _historialRefreshTick = 0;
  int _comprasRefreshTick = 0;

  @override
  Widget build(BuildContext context) {
    final inventarioAsync = ref.watch(inventarioCajasProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Inventario de cajas')),
      body: inventarioAsync.when(
        loading: () => const CargandoIndicador(),
        error: (_, _) => EstadoError(
          descripcion: 'No se pudo cargar el inventario de cajas.',
          onReintentar: () => ref.invalidate(inventarioCajasProvider),
        ),
        data: (resumen) => RefreshIndicator(
          color: AppColors.primario,
          backgroundColor: AppColors.surface,
          onRefresh: () async {
            ref.invalidate(inventarioCajasProvider);
            setState(() {
              _historialRefreshTick++;
              _comprasRefreshTick++;
            });
          },
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.md),
            children: [
              Row(
                children: [
                  Expanded(
                    child: _TarjetaEstado(
                      titulo: 'Disponibles',
                      valor: resumen.cajasDisponibles,
                      color: AppColors.primario,
                      icono: CupertinoIcons.cube_box,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: _TarjetaEstado(
                      titulo: 'Ocupadas',
                      valor: resumen.cajasOcupadas,
                      color: AppColors.advertencia,
                      icono: CupertinoIcons.archivebox,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: _TarjetaEstado(
                      titulo: 'Dañadas',
                      valor: resumen.cajasDanadas,
                      color: AppColors.error,
                      icono: CupertinoIcons.xmark_circle,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xl),
              Text('Registrar movimiento',
                  style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: AppSpacing.sm),
              _BotonMovimiento(
                icono: CupertinoIcons.plus_square,
                titulo: 'Compra de cajas (fiada)',
                color: AppColors.primario,
                onTap: () async {
                  await Navigator.of(context).push(MaterialPageRoute(
                    builder: (_) => const RegistrarCompraCajasScreen(),
                  ));
                  setState(() {
                    _historialRefreshTick++;
                    _comprasRefreshTick++;
                  });
                },
              ),
              const SizedBox(height: AppSpacing.sm),
              _BotonMovimiento(
                icono: CupertinoIcons.xmark_circle,
                titulo: 'Caja dañada (descarte permanente)',
                color: AppColors.error,
                onTap: () => _abrirDialogoDanada(context, ref),
              ),
              const SizedBox(height: AppSpacing.xl),
              Text('Compras y deudas', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: AppSpacing.sm),
              ListaPaginada<CompraCajas>(
                key: ValueKey('compras-cajas-$_comprasRefreshTick'),
                cargarPagina: ({required limite, required desplazamiento}) =>
                    ref.read(consultarComprasCajasProvider).ejecutar(
                          limite: limite,
                          desplazamiento: desplazamiento,
                        ),
                itemBuilder: (context, compra) => _FilaCompraCajas(
                  compra: compra,
                  onAbonado: () => setState(() => _comprasRefreshTick++),
                ),
                estadoVacio: (context) => Text(
                  'Todavía no hay compras de cajas registradas.',
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(color: AppColors.textoSecundario),
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              Text('Historial de movimientos',
                  style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: AppSpacing.sm),
              ListaPaginada<MovimientoCaja>(
                key: ValueKey('historial-cajas-$_historialRefreshTick'),
                cargarPagina: ({required limite, required desplazamiento}) =>
                    ref.read(consultarMovimientosCajaProvider).ejecutar(
                          limite: limite,
                          desplazamiento: desplazamiento,
                        ),
                itemBuilder: (context, m) => _FilaMovimiento(movimiento: m),
                estadoVacio: (context) => Text(
                  'Todavía no hay movimientos registrados.',
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(color: AppColors.textoSecundario),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _abrirDialogoDanada(BuildContext context, WidgetRef ref) async {
    final controlador = TextEditingController();
    final resultado = await showDialog<int>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: const Text('Cajas dañadas'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: controlador,
              autofocus: true,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(hintText: 'Cantidad de cajas'),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              'Se descartan de forma permanente — no hay reparación.',
              style: Theme.of(context)
                  .textTheme
                  .labelSmall
                  ?.copyWith(color: AppColors.textoSecundario),
            ),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar')),
          TextButton(
            onPressed: () {
              final cantidad = int.tryParse(controlador.text.trim());
              Navigator.pop(context, cantidad);
            },
            child: const Text('Registrar'),
          ),
        ],
      ),
    );

    if (resultado == null || resultado <= 0) return;

    try {
      await ref
          .read(registrarCajaDanadaProvider)
          .ejecutar(cantidad: resultado, fecha: DateTime.now());
      ref.invalidate(inventarioCajasProvider);
      setState(() => _historialRefreshTick++);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Movimiento registrado')),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No se pudo registrar el movimiento')),
        );
      }
    }
  }
}

class _TarjetaEstado extends StatelessWidget {
  final String titulo;
  final int valor;
  final Color color;
  final IconData icono;

  const _TarjetaEstado({
    required this.titulo,
    required this.valor,
    required this.color,
    required this.icono,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icono, color: color, size: 20),
            const SizedBox(height: AppSpacing.sm),
            Text('$valor',
                style: Theme.of(context)
                    .textTheme
                    .displayMedium
                    ?.copyWith(color: color, fontSize: 24)),
            Text(titulo,
                style: Theme.of(context)
                    .textTheme
                    .labelSmall
                    ?.copyWith(color: AppColors.textoSecundario)),
          ],
        ),
      ),
    );
  }
}

class _BotonMovimiento extends StatelessWidget {
  final IconData icono;
  final String titulo;
  final Color color;
  final VoidCallback onTap;

  const _BotonMovimiento({
    required this.icono,
    required this.titulo,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.md),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              Icon(icono, color: color, size: 20),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(titulo, style: Theme.of(context).textTheme.bodyLarge),
              ),
              const Icon(CupertinoIcons.chevron_forward,
                  size: 16, color: AppColors.textoSecundario),
            ],
          ),
        ),
      ),
    );
  }
}

/// Sin reparación (decisión confirmada) — solo 5 tipos de movimiento.
class _FilaMovimiento extends StatelessWidget {
  final MovimientoCaja movimiento;
  const _FilaMovimiento({required this.movimiento});

 (IconData, Color, String, bool) get _presentacion {
    switch (movimiento.tipoMovimiento) {
      case TipoMovimientoCaja.entradaCompra:
        return (CupertinoIcons.plus_square, AppColors.primario, 'Compra de cajas', true);
      case TipoMovimientoCaja.salidaCosecha:
        return (CupertinoIcons.arrow_up_right_square, AppColors.advertencia,
            'Salida por cosecha', false);
      case TipoMovimientoCaja.retornoVenta:
        return (CupertinoIcons.arrow_down_left_square, AppColors.primario,
            'Retorno por venta', true);
      case TipoMovimientoCaja.retornoMerma:
        return (CupertinoIcons.arrow_down_left_square, AppColors.primario,
            'Retorno por merma', true);
      case TipoMovimientoCaja.danada:
        return (CupertinoIcons.xmark_square, AppColors.error,
            'Caja dañada (descarte)', false);
      case TipoMovimientoCaja.ajusteCosechaAumento:
        return (CupertinoIcons.arrow_up_square, AppColors.advertencia,
            'Ajuste de cosecha (+)', false);
      case TipoMovimientoCaja.ajusteCosechaDisminucion:
        return (CupertinoIcons.arrow_down_square, AppColors.primario,
            'Ajuste de cosecha (−)', true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final (icono, color, etiqueta, esPositivo) = _presentacion;
    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          children: [
            Icon(icono, color: color, size: 18),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(etiqueta, style: Theme.of(context).textTheme.bodyLarge),
                  Text(
                    formatearFecha(movimiento.fecha),
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(color: AppColors.textoSecundario),
                  ),
                ],
              ),
            ),
            Text(
              '${esPositivo ? '+' : '-'}${movimiento.cantidad}',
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

class _FilaCompraCajas extends ConsumerWidget {
  final CompraCajas compra;
  final VoidCallback onAbonado;
  const _FilaCompraCajas({required this.compra, required this.onAbonado});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final saldoAsync = ref.watch(saldoCompraCajasProvider(compra.sync.id));

    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${compra.cantidadCajas} cajas · ${compra.tipoCaja == TipoCajaCompra.nueva ? 'Nuevas' : 'Usadas'}',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      Text(
                        formatearFecha(compra.fecha),
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(color: AppColors.textoSecundario),
                      ),
                    ],
                  ),
                ),
                Text(
                  formatearDinero(compra.montoTotal),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            saldoAsync.when(
              loading: () => const SizedBox(
                height: 20,
                child: Center(
                  child: SizedBox(
                    width: 14,
                    height: 14,
                    child: CircularProgressIndicator(
                        strokeWidth: 2, color: AppColors.textoSecundario),
                  ),
                ),
              ),
              error: (_, _) => Text(
                'No se pudo calcular el saldo.',
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(color: AppColors.error),
              ),
              data: (saldo) => Row(
                children: [
                  Expanded(
                    child: Text(
                      saldo.estaSaldada
                          ? 'Pagada por completo'
                          : 'Debe ${formatearDinero(saldo.saldoPendiente)}',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: saldo.estaSaldada
                                ? AppColors.primario
                                : AppColors.advertencia,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ),
                  if (!saldo.estaSaldada)
                    TextButton(
                      onPressed: () => _abrirDialogoAbono(context, ref, saldo),
                      child: const Text('Abonar'),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _abrirDialogoAbono(
    BuildContext context,
    WidgetRef ref,
    SaldoCompraCajas saldo,
  ) async {
    final controladorMonto = TextEditingController();
    final controladorNota = TextEditingController();

    final confirmado = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: const Text('Registrar abono'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Saldo pendiente: ${formatearDinero(saldo.saldoPendiente)}',
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: AppColors.textoSecundario),
            ),
            const SizedBox(height: AppSpacing.sm),
            TextField(
              controller: controladorMonto,
              autofocus: true,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(hintText: 'Monto del abono'),
            ),
            const SizedBox(height: AppSpacing.sm),
            TextField(
              controller: controladorNota,
              decoration: const InputDecoration(hintText: 'Nota (opcional)'),
            ),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancelar')),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Guardar'),
          ),
        ],
      ),
    );

    if (confirmado != true) return;
    final monto = double.tryParse(controladorMonto.text.trim());
    if (monto == null || monto <= 0) return;

    try {
      await ref.read(registrarAbonoCompraCajasProvider).ejecutar(
            compraCajasId: compra.sync.id,
            monto: monto,
            fecha: DateTime.now(),
            nota: controladorNota.text.trim().isEmpty
                ? null
                : controladorNota.text.trim(),
          );
      ref.invalidate(saldoCompraCajasProvider(compra.sync.id));
      onAbonado();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Abono registrado')),
        );
      }
    } on AbonoExcedeSaldoException {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text('El abono no puede ser mayor al saldo pendiente.')),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No se pudo registrar el abono.')),
        );
      }
    }
  }
}
