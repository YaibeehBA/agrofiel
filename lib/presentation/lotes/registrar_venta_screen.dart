import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:agrofield_app/domain/entities/catalogos.dart';
import 'package:agrofield_app/domain/entities/lote.dart';
import 'package:agrofield_app/domain/services/calculadora_disponibilidad_lote.dart';
import 'package:agrofield_app/application/ventas/registrar_venta.dart';
import '../../core/theme/app_theme.dart';
import '../../core/di/providers.dart';
import '../../shared/widgets/estados.dart';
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
  String? clasificacionId;
  final controladorCantidad = TextEditingController();
  final controladorPrecio = TextEditingController();
}

class _RegistrarVentaScreenState extends ConsumerState<RegistrarVentaScreen> {
  final _formKey = GlobalKey<FormState>();
  String? _clienteId;
  DateTime _fecha = DateTime.now();
  final List<_DetalleVentaRow> _detalles = [_DetalleVentaRow()];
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
      final tieneAlgo = d.clasificacionId != null ||
          d.controladorCantidad.text.trim().isNotEmpty ||
          d.controladorPrecio.text.trim().isNotEmpty;
      // Fila totalmente vacía (el usuario le dio "+ Agregar" pero nunca la
      // tocó) — se ignora sin problema, es la única situación válida para
      // saltarse una fila en silencio.
      if (!tieneAlgo) continue;

      // Cualquier fila con AL MENOS un campo lleno debe estar completa. Si
      // se descarta en silencio una fila a medias (ej. cajas y precio
      // puestos pero sin clasificación seleccionada), la venta se registra
      // "bien" pero con menos cajas de las que el usuario realmente quería
      // vender — eso pasó exactamente en el reporte de bug de esta fase.
      if (d.clasificacionId == null) {
        setState(() => _error =
            'Falta seleccionar la clasificación en una de las filas.');
        return;
      }
      final cantidadTexto = d.controladorCantidad.text.trim();
      final precioTexto = d.controladorPrecio.text.trim();
      if (cantidadTexto.isEmpty || precioTexto.isEmpty) {
        setState(() =>
            _error = 'Falta la cantidad de cajas o el precio en una de las filas.');
        return;
      }
      final cantidad = int.tryParse(cantidadTexto);
      final precio = double.tryParse(precioTexto);
      if (cantidad == null || cantidad <= 0) {
        setState(() =>
            _error = 'La cantidad de cajas debe ser un número mayor a 0.');
        return;
      }
      if (precio == null || precio < 0) {
        setState(() => _error = 'El precio no es válido.');
        return;
      }

      detalles.add(DetalleVentaInput(
        clasificacionId: d.clasificacionId!,
        cantidadCajas: cantidad,
        precioUnitario: precio,
      ));
    }

    if (detalles.isEmpty) {
      setState(() =>
          _error = 'Agrega al menos una clasificación con cajas y precio');
      return;
    }

    setState(() {
      _guardando = true;
      _error = null;
    });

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
                  data: (mermas) {
                    final disponibilidad =
                        CalculadoraDisponibilidadLote().calcular(
                      cosechado: lote.clasificaciones,
                      ventas: ventas,
                      mermas: mermas,
                    );
                    return _formulario(
                      lote: lote,
                      nombresPorId: {
                        for (final c in todasLasClasificaciones)
                          c.sync.id: c.nombre
                      },
                      clientes: clientes,
                      disponibilidad: disponibilidad,
                    );
                  },
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _formulario({
    required Lote lote,
    required Map<String, String> nombresPorId,
    required List<Cliente> clientes,
    required Map<String, DisponibilidadClasificacion> disponibilidad,
  }) {
    // Solo se puede vender de las clasificaciones que efectivamente se
    // cosecharon en ESTE lote — no de todo el catálogo del sector.
    final clasificacionesDelLote = lote.clasificaciones;

    if (clasificacionesDelLote.isEmpty) {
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Clasificaciones vendidas',
                  style: Theme.of(context).textTheme.labelLarge),
              TextButton.icon(
                onPressed: () => setState(() => _detalles.add(_DetalleVentaRow())),
                icon: const Icon(CupertinoIcons.add, size: 16),
                label: const Text('Agregar'),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          for (var i = 0; i < _detalles.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: _FilaVenta(
                fila: _detalles[i],
                otrasFilas: _detalles.where((f) => f != _detalles[i]).toList(),
                clasificacionesDelLote: clasificacionesDelLote,
                nombresPorId: nombresPorId,
                disponibilidad: disponibilidad,
                onEliminar: _detalles.length > 1
                    ? () => setState(() => _detalles.removeAt(i))
                    : null,
                onCambio: () => setState(() {}),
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
                  : const Text('Registrar venta'),
            ),
          ),
        ],
      ),
    );
  }
}

class _FilaVenta extends StatelessWidget {
  final _DetalleVentaRow fila;
  final List<_DetalleVentaRow> otrasFilas;
  final List<LoteClasificacion> clasificacionesDelLote;
  final Map<String, String> nombresPorId;
  final Map<String, DisponibilidadClasificacion> disponibilidad;
  final VoidCallback? onEliminar;
  final VoidCallback onCambio;

  const _FilaVenta({
    required this.fila,
    required this.otrasFilas,
    required this.clasificacionesDelLote,
    required this.nombresPorId,
    required this.disponibilidad,
    required this.onEliminar,
    required this.onCambio,
  });

  /// Disponible real DESPUÉS de descontar lo que ya se puso en otras filas
  /// de la misma clasificación dentro de esta misma venta — sin esto, el
  /// hint en pantalla no reflejaría que dos filas de "Segunda" compiten por
  /// las mismas cajas (el bug real vive en el dominio y ya está corregido
  /// ahí; esto es solo para que la UI avise ANTES de intentar guardar).
  int _disponibleAjustado(String clasificacionId) {
    final original = disponibilidad[clasificacionId]?.disponibles ?? 0;
    final usadoEnOtrasFilas = otrasFilas
        .where((f) => f.clasificacionId == clasificacionId)
        .fold(0, (acc, f) => acc + (int.tryParse(f.controladorCantidad.text) ?? 0));
    return original - usadoEnOtrasFilas;
  }

  @override
  Widget build(BuildContext context) {
    final disponibleSeleccion = fila.clasificacionId != null
        ? _disponibleAjustado(fila.clasificacionId!)
        : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: DropdownButtonFormField<String>(
                initialValue: fila.clasificacionId,
                hint: const Text('Clasificación'),
                isExpanded: true,
                items: clasificacionesDelLote.map((c) {
                  final disponible = _disponibleAjustado(c.clasificacionId);
                  final nombre = nombresPorId[c.clasificacionId] ?? 'Clasificación';
                  return DropdownMenuItem(
                    value: c.clasificacionId,
                    child: Text('$nombre — $disponible disp.'),
                  );
                }).toList(),
                onChanged: (valor) {
                  fila.clasificacionId = valor;
                  onCambio();
                },
              ),
            ),
            if (onEliminar != null)
              IconButton(
                icon:
                    const Icon(CupertinoIcons.minus_circle, color: AppColors.error),
                onPressed: onEliminar,
              ),
          ],
        ),
        if (disponibleSeleccion != null) ...[
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.only(left: AppSpacing.xs),
            child: Text(
              'Quedan $disponibleSeleccion cajas disponibles de esta clasificación',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: disponibleSeleccion > 0
                        ? AppColors.textoSecundario
                        : AppColors.error,
                  ),
            ),
          ),
        ],
        const SizedBox(height: AppSpacing.sm),
        Row(
          children: [
            Expanded(
              child: TextFormField(
                controller: fila.controladorCantidad,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(hintText: 'Cajas'),
                onChanged: (_) => onCambio(),
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: TextFormField(
                controller: fila.controladorPrecio,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(hintText: 'Precio/caja'),
              ),
            ),
          ],
        ),
      ],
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
