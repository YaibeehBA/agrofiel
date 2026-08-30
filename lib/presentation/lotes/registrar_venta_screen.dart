import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:agrofield_app/domain/entities/catalogos.dart';
import 'package:agrofield_app/domain/services/calculadora_disponibilidad_lote.dart'show CantidadExcedeDisponibleException;
import 'package:agrofield_app/application/ventas/registrar_venta.dart';
import 'package:agrofield_app/application/lotes/ajustar_cosecha.dart' show LoteCerradoException;
import '../../core/theme/app_theme.dart';
import '../../core/di/providers.dart';
import '../../shared/formatters.dart';
import '../../shared/widgets/estados.dart';
import 'widgets/tarjeta_clasificacion_input.dart';
import 'widgets/modal_resumen_registro.dart';
import '../sectores/sectores_providers.dart';
import 'lotes_providers.dart';

class RegistrarVentaScreen extends ConsumerStatefulWidget {
  final String loteId;
  final String sectorId;
  const RegistrarVentaScreen(
      {super.key, required this.loteId, required this.sectorId});

  @override
  ConsumerState<RegistrarVentaScreen> createState() =>
      _RegistrarVentaScreenState();
}

class _DetalleVentaRow {
  final String clasificacionId;
  final controladorCantidad = TextEditingController();
  final controladorPrecio = TextEditingController();
  _DetalleVentaRow({required this.clasificacionId});
}

class _RegistrarVentaScreenState extends ConsumerState<RegistrarVentaScreen> {
  final _formKey = GlobalKey<FormState>();
  String? _clienteId;
  DateTime _fecha = DateTime.now();
  final List<_DetalleVentaRow> _detalles = [];
  bool _detallesInicializados = false;
  Map<String, String> _nombresPorId = {};
  bool _guardando = false;
  String? _error;

  @override
  void dispose() {
    for (final d in _detalles) {
      d.controladorCantidad.dispose();
      d.controladorPrecio.dispose();
    }
    super.dispose();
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
    final detalles = <DetalleVentaInput>[];
    for (final d in _detalles) {
      final cantidadTexto = d.controladorCantidad.text.trim();
      final precioTexto = d.controladorPrecio.text.trim();
      final tieneAlgo = cantidadTexto.isNotEmpty || precioTexto.isNotEmpty;
      if (!tieneAlgo) continue;

      if (cantidadTexto.isEmpty || precioTexto.isEmpty) {
        setState(() => _error =
            'Completa cantidad y precio de "${_nombresPorId[d.clasificacionId] ?? 'esa clasificación'}", o déjala vacía si no se vendió.');
        return;
      }
      final cantidad = int.tryParse(cantidadTexto);
      final precio = double.tryParse(precioTexto);
      if (cantidad == null || cantidad <= 0) {
        setState(() => _error =
            'La cantidad de "${_nombresPorId[d.clasificacionId] ?? 'esa clasificación'}" debe ser mayor a 0.');
        return;
      }
      if (precio == null || precio < 0) {
        setState(() => _error =
            'El precio de "${_nombresPorId[d.clasificacionId] ?? 'esa clasificación'}" no es válido.');
        return;
      }

      detalles.add(DetalleVentaInput(
        clasificacionId: d.clasificacionId,
        cantidadCajas: cantidad,
        precioUnitario: precio,
      ));
    }

    if (detalles.isEmpty) {
      setState(() =>
          _error = 'Ingresa cantidad y precio de al menos una clasificación');
      return;
    }

    setState(() => _error = null);

    final total =
        detalles.fold<double>(0, (acc, d) => acc + d.cantidadCajas * d.precioUnitario);

    final confirmado = await ModalResumenRegistro.mostrar(
      context,
      titulo: 'Confirmar venta',
      nota: 'Revisa que cada línea esté correcta antes de registrar.',
      columnas: const [
        ColumnaResumen('Clasif.', flex: 4),
        ColumnaResumen('Cant.', flex: 2, alineacion: TextAlign.center),
        ColumnaResumen('P. Unit.', flex: 3, alineacion: TextAlign.right),
        ColumnaResumen('Subtotal', flex: 3, alineacion: TextAlign.right),
      ],
      filas: [
        for (final d in detalles)
          [
            Text(_nombresPorId[d.clasificacionId] ?? 'Clasificación',
                style: Theme.of(context).textTheme.bodyMedium,
                overflow: TextOverflow.ellipsis),
            Text('${d.cantidadCajas}',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium),
            Text(formatearDineroDouble(d.precioUnitario),
                textAlign: TextAlign.right,
                style: Theme.of(context).textTheme.bodyMedium),
            Text(formatearDineroDouble(d.cantidadCajas * d.precioUnitario),
                textAlign: TextAlign.right,
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(fontWeight: FontWeight.w600)),
          ],
      ],
      etiquetaTotal: 'Total a pagar',
      valorTotal: formatearDineroDouble(total),
      textoConfirmar: 'Confirmar venta',
    );
    if (confirmado != true) return;

    setState(() => _guardando = true);

    try {
      await ref.read(registrarVentaProvider).ejecutar(
            loteId: widget.loteId,
            clienteId: _clienteId,
            fecha: _fecha,
            detalles: detalles,
          );
      ref.invalidate(ventasPorLoteProvider(widget.loteId));
      ref.invalidate(rentabilidadLoteProvider(widget.loteId));
      ref.invalidate(resumenSectorProvider(widget.sectorId));
      ref.invalidate(lotesPorSectorProvider(widget.sectorId));
      if (mounted) Navigator.of(context).pop();
    } on CantidadExcedeDisponibleException catch (e) {
      setState(() => _error =
          'No hay suficientes cajas disponibles: pediste ${e.solicitado} pero solo quedan ${e.disponible}.');
    } on LoteCerradoException {
      setState(() => _error =
          'No se puede registrar la venta: el lote ya fue cerrado.');
    } catch (e) {
      setState(() => _error = 'No se pudo registrar la venta. Intenta de nuevo.');
    } finally {
      if (mounted) setState(() => _guardando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final loteAsync = ref.watch(loteDetalleProvider(widget.loteId));
    final clasificacionesAsync =
        ref.watch(clasificacionesActivasProvider(widget.sectorId));
    final clientesAsync = ref.watch(clientesActivosProvider);
    final ventasAsync = ref.watch(ventasPorLoteProvider(widget.loteId));
    final mermasAsync = ref.watch(mermasPorLoteProvider(widget.loteId));
    // Necesario para que la disponibilidad refleje ajustes de cosecha
    // posteriores al registro original (ver AjustarCosechaScreen). Sin
    // esto, la disponibilidad se calculaba sobre lote.clasificaciones
    // (la cantidad ORIGINAL) y nunca sobre la cantidad ya corregida.
    final cosechaAjustadaAsync =
        ref.watch(cosechaAjustadaProvider(widget.loteId));

    return Scaffold(
      appBar: AppBar(title: const Text('Registrar venta')),
      body: loteAsync.when(
        loading: () => const CargandoIndicador(),
        error: (_, _) => EstadoError(
          descripcion: 'No se pudo cargar el lote.',
          onReintentar: () => ref.invalidate(loteDetalleProvider(widget.loteId)),
        ),
        data: (lote) {
          if (lote == null) {
            return const EstadoError(descripcion: 'Este lote ya no existe.');
          }
          return clasificacionesAsync.when(
            loading: () => const CargandoIndicador(),
            error: (_, _) => EstadoError(
              descripcion: 'No se pudieron cargar las clasificaciones.',
              onReintentar: () => ref
                  .invalidate(clasificacionesActivasProvider(widget.sectorId)),
            ),
            data: (todasLasClasificaciones) => clientesAsync.when(
              loading: () => const CargandoIndicador(),
              error: (_, _) => EstadoError(
                descripcion: 'No se pudieron cargar los clientes.',
                onReintentar: () => ref.invalidate(clientesActivosProvider),
              ),
              data: (clientes) => ventasAsync.when(
                loading: () => const CargandoIndicador(),
                error: (_, _) => const CargandoIndicador(),
                data: (ventas) => mermasAsync.when(
                  loading: () => const CargandoIndicador(),
                  error: (_, _) => const CargandoIndicador(),
                  data: (mermas) => cosechaAjustadaAsync.when(
                    loading: () => const CargandoIndicador(),
                    error: (_, _) => const CargandoIndicador(),
                    data: (cosechaAjustada) {
                      // Disponible = cantidad REAL cosechada (con ajuste
                      // aplicado si existe) menos lo ya vendido y lo
                      // registrado como merma. Calculado manualmente
                      // aquí (en vez de con CalculadoraDisponibilidadLote
                      // sobre lote.clasificaciones) para que SÍ tome en
                      // cuenta un ajuste de cosecha posterior.
                      final disponibilidad = <String, int>{};
                      for (final c in lote.clasificaciones) {
                        final cantidadReal = cosechaAjustada[c.clasificacionId]
                                ?.cantidadReal ??
                            c.cantidadCajas.valor;

                        final cajasVendidas = ventas
                            .where((v) => !v.estaAnulada)
                            .expand((v) => v.detalles)
                            .where((d) => d.clasificacionId == c.clasificacionId)
                            .fold<int>(0, (acc, d) => acc + d.cantidadCajas.valor);

                        final cajasMerma = mermas
                            .where((m) => m.clasificacionId == c.clasificacionId)
                            .fold<int>(0, (acc, m) => acc + m.cantidadCajas.valor);

                        disponibilidad[c.clasificacionId] =
                            cantidadReal - cajasVendidas - cajasMerma;
                      }

                      _nombresPorId = {
                        for (final c in todasLasClasificaciones)
                          c.sync.id: c.nombre
                      };
                      if (!_detallesInicializados) {
                        for (final c in lote.clasificaciones) {
                          _detalles.add(_DetalleVentaRow(
                              clasificacionId: c.clasificacionId));
                        }
                        _detallesInicializados = true;
                      }
                      return _formulario(
                        clientes: clientes,
                        disponibilidad: disponibilidad,
                      );
                    },
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _formulario({
    required List<Cliente> clientes,
    required Map<String, int> disponibilidad,
  }) {
    if (_detalles.isEmpty) {
      return const EstadoVacio(
        icono: CupertinoIcons.exclamationmark_triangle,
        titulo: 'Este lote no tiene clasificaciones',
        descripcion:
            'No se puede registrar una venta porque el lote no tiene cajas cosechadas registradas.',
      );
    }

    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          Text('Cliente (opcional)', style: Theme.of(context).textTheme.labelLarge),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<String>(
                  initialValue: _clienteId,
                  hint: const Text('Sin cliente asignado'),
                  isExpanded: true,
                  items: clientes
                      .map((c) => DropdownMenuItem(
                          value: c.sync.id, child: Text(c.nombre)))
                      .toList(),
                  onChanged: (valor) => setState(() => _clienteId = valor),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              IconButton.filled(
                icon: const Icon(CupertinoIcons.add, size: 18),
                tooltip: 'Nuevo cliente',
                onPressed: () async {
                  final nombre = await _pedirTexto(context, 'Nombre del cliente');
                  if (nombre == null || nombre.trim().isEmpty) return;
                  final creado = await ref
                      .read(crearClienteProvider)
                      .ejecutar(nombre: nombre.trim());
                  ref.invalidate(clientesActivosProvider);
                  await ref.read(clientesActivosProvider.future);
                  if (!mounted) return;
                  setState(() => _clienteId = creado.sync.id);
                },
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Text('Fecha de venta', style: Theme.of(context).textTheme.labelLarge),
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
          const SizedBox(height: AppSpacing.lg),
          Text('Clasificaciones del lote',
              style: Theme.of(context).textTheme.labelLarge),
          Padding(
            padding: const EdgeInsets.only(top: 2, bottom: AppSpacing.sm),
            child: Text(
              'Llena cantidad y precio solo de lo que se vendió. Deja en blanco lo que no se vendió.',
              style: Theme.of(context)
                  .textTheme
                  .labelSmall
                  ?.copyWith(color: AppColors.textoSecundario),
            ),
          ),
          for (final fila in _detalles)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.xs),
              child: _tarjetaVenta(fila, disponibilidad),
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
                  : const Text('Registrar venta'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tarjetaVenta(
    _DetalleVentaRow fila,
    Map<String, int> disponibilidad,
  ) {
    final disponible = disponibilidad[fila.clasificacionId] ?? 0;
    final cantidadIngresada = int.tryParse(fila.controladorCantidad.text) ?? 0;
    final excede = cantidadIngresada > disponible;
    final sinStock = disponible <= 0;

    return StatefulBuilder(
      builder: (context, setLocal) => TarjetaClasificacionInput(
        nombre: _nombresPorId[fila.clasificacionId] ?? 'Clasificación',
        etiqueta: excede ? 'excede disp.' : '$disponible disp.',
        colorEtiqueta: excede ? AppColors.error : null,
        deshabilitada: sinStock,
        mensajeDeshabilitada: 'Sin stock disponible',
        campos: [
          TextFormField(
            controller: fila.controladorCantidad,
            keyboardType: TextInputType.number,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
            decoration: const InputDecoration(
              hintText: 'Cajas',
              isDense: true,
              contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 10),
            ),
            onChanged: (_) => setLocal(() {}),
          ),
          TextFormField(
            controller: fila.controladorPrecio,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
            decoration: const InputDecoration(
              hintText: r'$/caja',
              isDense: true,
              contentPadding: EdgeInsets.symmetric(horizontal: 8, vertical: 10),
            ),
          ),
        ],
      ),
    );
  }
}

Future<String?> _pedirTexto(BuildContext context, String hint) {
  final controlador = TextEditingController();
  return showDialog<String>(
    context: context,
    builder: (context) => AlertDialog(
      backgroundColor: AppColors.surface,
      title: Text(hint),
      content: TextField(controller: controlador, autofocus: true),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(context), child: const Text('Cancelar')),
        TextButton(
          onPressed: () => Navigator.pop(context, controlador.text),
          child: const Text('Crear'),
        ),
      ],
    ),
  );
}