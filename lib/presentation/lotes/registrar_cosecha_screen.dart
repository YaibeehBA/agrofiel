import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:agrofield_app/domain/entities/catalogos.dart';
import 'package:agrofield_app/application/lotes/registrar_cosecha.dart';
import '../../core/theme/app_theme.dart';
import '../../core/di/providers.dart';
import '../../shared/widgets/estados.dart';
import '../sectores/sectores_providers.dart';
import 'lotes_providers.dart';

class RegistrarCosechaScreen extends ConsumerStatefulWidget {
  final String sectorId;
  const RegistrarCosechaScreen({super.key, required this.sectorId});

  @override
  ConsumerState<RegistrarCosechaScreen> createState() =>
      _RegistrarCosechaScreenState();
}

class _DetalleFormRow {
  String? clasificacionId;
  final controladorCantidad = TextEditingController();
}

class _RegistrarCosechaScreenState
    extends ConsumerState<RegistrarCosechaScreen> {
  final _formKey = GlobalKey<FormState>();
  String? _cultivoId;
  DateTime _fecha = DateTime.now();
  final List<_DetalleFormRow> _detalles = [_DetalleFormRow()];
  bool _guardando = false;
  String? _error;

  @override
  void dispose() {
    for (final d in _detalles) {
      d.controladorCantidad.dispose();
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
          colorScheme: Theme.of(context).colorScheme.copyWith(
                primary: AppColors.primario,
                surface: AppColors.surface,
              ),
        ),
        child: child!,
      ),
    );
    if (elegida != null) setState(() => _fecha = elegida);
  }

  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate()) return;
    if (_cultivoId == null) {
      setState(() => _error = 'Selecciona qué cultivo cosechaste');
      return;
    }

    final detalles = <DetalleCosecha>[];
    for (final d in _detalles) {
      final tieneAlgo = d.clasificacionId != null ||
          d.controladorCantidad.text.trim().isNotEmpty;
      if (!tieneAlgo) continue; // fila totalmente vacía, se ignora sin problema

      if (d.clasificacionId == null) {
        setState(() => _error =
            'Falta seleccionar la clasificación en una de las filas.');
        return;
      }
      final cantidadTexto = d.controladorCantidad.text.trim();
      if (cantidadTexto.isEmpty) {
        setState(() =>
            _error = 'Falta la cantidad de cajas en una de las filas.');
        return;
      }
      final cantidad = int.tryParse(cantidadTexto);
      if (cantidad == null || cantidad <= 0) {
        setState(() =>
            _error = 'La cantidad de cajas debe ser un número mayor a 0.');
        return;
      }
      detalles.add(DetalleCosecha(
        clasificacionId: d.clasificacionId!,
        cantidadCajas: cantidad,
      ));
    }

    if (detalles.isEmpty) {
      setState(() => _error =
          'Agrega al menos una clasificación con cantidad de cajas');
      return;
    }

    setState(() {
      _guardando = true;
      _error = null;
    });

    try {
      await ref.read(registrarCosechaProvider).ejecutar(
            cultivoId: _cultivoId!,
            sectorId: widget.sectorId,
            fechaCosecha: _fecha,
            detalles: detalles,
          );
      ref.invalidate(lotesPorSectorProvider(widget.sectorId));
      ref.invalidate(resumenSectorProvider(widget.sectorId));
      if (mounted) Navigator.of(context).pop();
    } catch (e) {
      setState(() {
        _error = 'No se pudo registrar la cosecha. Intenta de nuevo.';
      });
    } finally {
      if (mounted) setState(() => _guardando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cultivosAsync = ref.watch(cultivosActivosProvider);
    final clasificacionesAsync = ref.watch(clasificacionesActivasProvider(widget.sectorId));

    return Scaffold(
      appBar: AppBar(title: const Text('Registrar cosecha')),
      body: cultivosAsync.when(
        loading: () => const CargandoIndicador(),
        error: (_, _) => EstadoError(
          descripcion: 'No se pudieron cargar los cultivos.',
          onReintentar: () => ref.invalidate(cultivosActivosProvider),
        ),
        data: (cultivos) => clasificacionesAsync.when(
          loading: () => const CargandoIndicador(),
          error: (_, _) => EstadoError(
            descripcion: 'No se pudieron cargar las clasificaciones.',
            onReintentar: () => ref.invalidate(clasificacionesActivasProvider(widget.sectorId)),
          ),
          data: (clasificaciones) => _formulario(cultivos, clasificaciones),
        ),
      ),
    );
  }

  Widget _formulario(
    List<Cultivo> cultivos,
    List<Clasificacion> clasificaciones,
  ) {
    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          Text('Cultivo', style: Theme.of(context).textTheme.labelLarge),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              Expanded(
                child: cultivos.isEmpty
                    ? Text(
                        'Todavía no tienes ningún cultivo creado.',
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(color: AppColors.textoSecundario),
                      )
                    : DropdownButtonFormField<String>(
                        initialValue: _cultivoId,
                        hint: const Text('Selecciona un cultivo'),
                        isExpanded: true,
                        items: cultivos
                            .map((c) => DropdownMenuItem(
                                  value: c.sync.id,
                                  child: Text(c.nombre),
                                ))
                            .toList(),
                        onChanged: (valor) => setState(() => _cultivoId = valor),
                      ),
              ),
              const SizedBox(width: AppSpacing.sm),
              IconButton.filled(
                icon: const Icon(CupertinoIcons.add, size: 18),
                tooltip: 'Nuevo cultivo',
                onPressed: () async {
                  final nombre = await _pedirTexto(context, 'Nombre del cultivo');
                  if (nombre == null || nombre.trim().isEmpty) return;
                  final creado = await ref
                      .read(crearCultivoProvider)
                      .ejecutar(nombre: nombre.trim());
                  // Espera a que la lista se recargue con el nuevo cultivo
                  // ANTES de seleccionarlo — si se selecciona antes, el
                  // dropdown queda con un valor que todavía no está en sus
                  // opciones y Flutter lanza un assertion error.
                  ref.invalidate(cultivosActivosProvider);
                  await ref.read(cultivosActivosProvider.future);
                  if (!mounted) return;
                  setState(() => _cultivoId = creado.sync.id);
                },
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Text('Fecha de cosecha', style: Theme.of(context).textTheme.labelLarge),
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
                  Text(
                    '${_fecha.day}/${_fecha.month}/${_fecha.year}',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Clasificaciones cosechadas',
                  style: Theme.of(context).textTheme.labelLarge),
              TextButton.icon(
                onPressed: () => setState(() => _detalles.add(_DetalleFormRow())),
                icon: const Icon(CupertinoIcons.add, size: 16),
                label: const Text('Agregar'),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          for (var i = 0; i < _detalles.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: _FilaDetalle(
                fila: _detalles[i],
                clasificaciones: clasificaciones,
                onEliminar: _detalles.length > 1
                    ? () => setState(() => _detalles.removeAt(i))
                    : null,
                onCambio: () => setState(() {}),
                onCrearClasificacion: () async {
                  final nombre =
                      await _pedirTexto(context, 'Nombre de la clasificación');
                  if (nombre == null || nombre.trim().isEmpty) return;
                  final creada = await ref
                      .read(crearClasificacionPersonalizadaProvider)
                      .ejecutar(nombre: nombre.trim(), sectorId: widget.sectorId);
                  ref.invalidate(clasificacionesActivasProvider(widget.sectorId));
                  await ref.read(
                      clasificacionesActivasProvider(widget.sectorId).future);
                  if (!mounted) return;
                  setState(() => _detalles[i].clasificacionId = creada.sync.id);
                },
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
                  : const Text('Registrar cosecha'),
            ),
          ),
        ],
      ),
    );
  }
}

class _FilaDetalle extends StatelessWidget {
  final _DetalleFormRow fila;
  final List<Clasificacion> clasificaciones;
  final VoidCallback? onEliminar;
  final VoidCallback onCambio;
  final Future<void> Function() onCrearClasificacion;

  const _FilaDetalle({
    required this.fila,
    required this.clasificaciones,
    required this.onEliminar,
    required this.onCambio,
    required this.onCrearClasificacion,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 3,
          child: DropdownButtonFormField<String>(
            initialValue: fila.clasificacionId,
            hint: const Text('Clasificación'),
            isExpanded: true,
            items: clasificaciones
                .map((c) =>
                    DropdownMenuItem(value: c.sync.id, child: Text(c.nombre)))
                .toList(),
            onChanged: (valor) {
              fila.clasificacionId = valor;
              onCambio();
            },
          ),
        ),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          flex: 2,
          child: TextFormField(
            controller: fila.controladorCantidad,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(hintText: 'Cajas'),
          ),
        ),
        IconButton(
          icon: const Icon(CupertinoIcons.add_circled, color: AppColors.primario),
          tooltip: 'Nueva clasificación',
          onPressed: onCrearClasificacion,
        ),
        if (onEliminar != null)
          IconButton(
            icon: const Icon(CupertinoIcons.minus_circle, color: AppColors.error),
            onPressed: onEliminar,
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
