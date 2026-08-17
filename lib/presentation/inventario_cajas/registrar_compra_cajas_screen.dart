import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:agrofield_app/domain/value_objects/enums.dart';
import '../../core/theme/app_theme.dart';
import '../../core/di/providers.dart';
import '../../shared/formatters.dart';
import 'inventario_cajas_providers.dart';

class RegistrarCompraCajasScreen extends ConsumerStatefulWidget {
  const RegistrarCompraCajasScreen({super.key});

  @override
  ConsumerState<RegistrarCompraCajasScreen> createState() =>
      _RegistrarCompraCajasScreenState();
}

class _RegistrarCompraCajasScreenState
    extends ConsumerState<RegistrarCompraCajasScreen> {
  final _formKey = GlobalKey<FormState>();
  TipoCajaCompra _tipo = TipoCajaCompra.nueva;
  DateTime _fecha = DateTime.now();
  final _controladorCantidad = TextEditingController();
  final _controladorPrecioUnitario = TextEditingController();
  bool _guardando = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    // El total se recalcula en vivo mientras el usuario escribe cantidad o
    // precio unitario — por eso ambos controladores disparan setState.
    _controladorCantidad.addListener(_actualizarVistaTotal);
    _controladorPrecioUnitario.addListener(_actualizarVistaTotal);
  }

  @override
  void dispose() {
    _controladorCantidad.dispose();
    _controladorPrecioUnitario.dispose();
    super.dispose();
  }

  void _actualizarVistaTotal() => setState(() {});

  double? get _totalCalculado {
    final cantidad = int.tryParse(_controladorCantidad.text.trim());
    final precioUnitario = double.tryParse(_controladorPrecioUnitario.text.trim());
    if (cantidad == null || precioUnitario == null) return null;
    return cantidad * precioUnitario;
  }

  Future<void> _elegirFecha() async {
    final elegida = await showDatePicker(
      context: context,
      initialDate: _fecha,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: Theme.of(context)
              .colorScheme
              .copyWith(primary: AppColors.primario, surface: AppColors.surface),
        ),
        child: child!,
      ),
    );
    if (elegida != null) setState(() => _fecha = elegida);
  }

  Future<void> _guardar() async {
    final cantidad = int.tryParse(_controladorCantidad.text.trim());
    if (cantidad == null || cantidad <= 0) {
      setState(() => _error = 'Ingresa una cantidad de cajas válida');
      return;
    }
    final precioUnitario = double.tryParse(_controladorPrecioUnitario.text.trim());
    if (precioUnitario == null || precioUnitario < 0) {
      setState(() => _error = 'Ingresa un precio por caja válido');
      return;
    }

    setState(() {
      _guardando = true;
      _error = null;
    });

    try {
      // El caso de uso y el esquema siguen guardando `montoTotal` (es lo
      // que importa para la deuda/abonos) — el precio unitario es solo un
      // dato de captura en esta pantalla, se multiplica aquí antes de
      // llamar al caso de uso.
      await ref.read(registrarCompraCajasProvider).ejecutar(
            cantidadCajas: cantidad,
            tipoCaja: _tipo,
            montoTotal: cantidad * precioUnitario,
            fecha: _fecha,
          );
      ref.invalidate(inventarioCajasProvider);
      if (mounted) Navigator.of(context).pop();
    } catch (e) {
      setState(() => _error = 'No se pudo registrar la compra. Intenta de nuevo.');
    } finally {
      if (mounted) setState(() => _guardando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final total = _totalCalculado;

    return Scaffold(
      appBar: AppBar(title: const Text('Compra de cajas')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.md),
          children: [
            Text('Tipo de caja', style: Theme.of(context).textTheme.labelLarge),
            const SizedBox(height: AppSpacing.sm),
            SegmentedButton<TipoCajaCompra>(
              segments: const [
                ButtonSegment(value: TipoCajaCompra.nueva, label: Text('Nueva')),
                ButtonSegment(value: TipoCajaCompra.usada, label: Text('Usada')),
              ],
              selected: {_tipo},
              onSelectionChanged: (seleccion) =>
                  setState(() => _tipo = seleccion.first),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text('Cantidad de cajas', style: Theme.of(context).textTheme.labelLarge),
            const SizedBox(height: AppSpacing.sm),
            TextFormField(
              controller: _controladorCantidad,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(hintText: 'Ej. 80'),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text('Precio por caja', style: Theme.of(context).textTheme.labelLarge),
            const SizedBox(height: AppSpacing.sm),
            TextFormField(
              controller: _controladorPrecioUnitario,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(hintText: 'Ej. 3.00'),
            ),
            const SizedBox(height: AppSpacing.md),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: AppColors.primarioContenedor,
                borderRadius: BorderRadius.circular(AppRadius.sm),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Total a pagar',
                      style: Theme.of(context)
                          .textTheme
                          .labelLarge
                          ?.copyWith(color: AppColors.textoSecundario)),
                  Text(
                    total != null ? formatearDineroDouble(total) : '—',
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge
                        ?.copyWith(color: AppColors.primario),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              'Esta compra queda registrada como fiada — podrás abonarla '
              'parcial o totalmente después desde el listado de compras.',
              style: Theme.of(context)
                  .textTheme
                  .labelSmall
                  ?.copyWith(color: AppColors.textoSecundario),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text('Fecha', style: Theme.of(context).textTheme.labelLarge),
            const SizedBox(height: AppSpacing.sm),
            InkWell(
              borderRadius: BorderRadius.circular(AppRadius.sm),
              onTap: _elegirFecha,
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
                    Text('${_fecha.day}/${_fecha.month}/${_fecha.year}',
                        style: Theme.of(context).textTheme.bodyLarge),
                  ],
                ),
              ),
            ),
            if (_error != null) ...[
              const SizedBox(height: AppSpacing.sm),
              Text(_error!, style: const TextStyle(color: AppColors.error)),
            ],
            const SizedBox(height: AppSpacing.lg),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _guardando ? null : _guardar,
                child: _guardando
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                            strokeWidth: 2, color: AppColors.background),
                      )
                    : const Text('Registrar compra'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}