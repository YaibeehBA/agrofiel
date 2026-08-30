import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:agrofield_app/domain/entities/catalogos.dart';
import 'package:agrofield_app/application/lotes/registrar_cosecha.dart';
import '../../core/theme/app_theme.dart';
import '../../core/di/providers.dart';
import '../../shared/widgets/estados.dart';
import 'widgets/tarjeta_clasificacion_input.dart';
import 'widgets/modal_resumen_registro.dart';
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
  final String clasificacionId;
  final controladorCantidad = TextEditingController();
  _DetalleFormRow({required this.clasificacionId});
}

class _RegistrarCosechaScreenState
    extends ConsumerState<RegistrarCosechaScreen> {
  final _formKey = GlobalKey<FormState>();
  String? _cultivoId;
  DateTime _fecha = DateTime.now();
  final List<_DetalleFormRow> _detalles = [];
  bool _detallesInicializados = false;
  final Map<String, String> _nombresPorId = {};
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

  void _agregarFilaPara(Clasificacion c) {
    setState(() {
      _detalles.add(_DetalleFormRow(clasificacionId: c.sync.id));
      _nombresPorId[c.sync.id] = c.nombre;
    });
  }

  Future<void> _crearClasificacionNueva() async {
    final nombre = await _pedirTexto(context, 'Nombre de la clasificación');
    if (nombre == null || nombre.trim().isEmpty) return;
    final creada = await ref
        .read(crearClasificacionPersonalizadaProvider)
        .ejecutar(nombre: nombre.trim(), sectorId: widget.sectorId);
    ref.invalidate(clasificacionesActivasProvider(widget.sectorId));
    if (!mounted) return;
    _agregarFilaPara(creada);
  }

  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate()) return;
    if (_cultivoId == null) {
      setState(() => _error = 'Selecciona qué cultivo cosechaste');
      return;
    }

    final detalles = <DetalleCosecha>[];
    for (final d in _detalles) {
      final cantidadTexto = d.controladorCantidad.text.trim();
      if (cantidadTexto.isEmpty) continue;

      final cantidad = int.tryParse(cantidadTexto);
      if (cantidad == null || cantidad <= 0) {
        setState(() => _error =
            'La cantidad de "${_nombresPorId[d.clasificacionId] ?? 'esa clasificación'}" debe ser mayor a 0.');
        return;
      }
      detalles.add(DetalleCosecha(
        clasificacionId: d.clasificacionId,
        cantidadCajas: cantidad,
      ));
    }

    if (detalles.isEmpty) {
      setState(() =>
          _error = 'Ingresa la cantidad de al menos una clasificación');
      return;
    }

    setState(() => _error = null);

    final totalCajas = detalles.fold(0, (acc, d) => acc + d.cantidadCajas);

    final confirmado = await ModalResumenRegistro.mostrar(
      context,
      titulo: 'Confirmar cosecha',
      nota: 'Revisa que cada cantidad esté correcta antes de registrar.',
      columnas: const [
        ColumnaResumen('Clasificación', flex: 6),
        ColumnaResumen('Cajas', flex: 4, alineacion: TextAlign.right),
      ],
      filas: [
        for (final d in detalles)
          [
            Text(_nombresPorId[d.clasificacionId] ?? 'Clasificación',
                style: Theme.of(context).textTheme.bodyMedium,
                overflow: TextOverflow.ellipsis),
            Text('${d.cantidadCajas}',
                textAlign: TextAlign.right,
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(fontWeight: FontWeight.w600)),
          ],
      ],
      etiquetaTotal: 'Total cosechado',
      valorTotal: '$totalCajas cajas',
      textoConfirmar: 'Confirmar cosecha',
    );
    if (confirmado != true) return;

    setState(() => _guardando = true);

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
    final clasificacionesAsync =
        ref.watch(clasificacionesActivasProvider(widget.sectorId));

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
            onReintentar: () =>
                ref.invalidate(clasificacionesActivasProvider(widget.sectorId)),
          ),
          data: (clasificaciones) {
            if (!_detallesInicializados) {
              for (final c in clasificaciones) {
                _detalles.add(_DetalleFormRow(clasificacionId: c.sync.id));
                _nombresPorId[c.sync.id] = c.nombre;
              }
              _detallesInicializados = true;
            }
            return _formulario(cultivos);
          },
        ),
      ),
    );
  }

  Widget _formulario(List<Cultivo> cultivos) {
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
          Text('Clasificaciones cosechadas',
              style: Theme.of(context).textTheme.labelLarge),
          Padding(
            padding: const EdgeInsets.only(top: 2, bottom: AppSpacing.sm),
            child: Text(
              'Ingresa la cantidad solo de lo que se cosechó. Deja en blanco lo que no aplica.',
              style: Theme.of(context)
                  .textTheme
                  .labelSmall
                  ?.copyWith(color: AppColors.textoSecundario),
            ),
          ),
          if (_detalles.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
              child: Text(
                'Este sector todavía no tiene clasificaciones. Crea una abajo.',
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(color: AppColors.textoSecundario),
              ),
            )
          else
            for (final fila in _detalles)
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                child: TarjetaClasificacionInput(
                  nombre: _nombresPorId[fila.clasificacionId] ?? 'Clasificación',
                  campos: [
                    TextFormField(
                      controller: fila.controladorCantidad,
                      keyboardType: TextInputType.number,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium,
                      decoration: const InputDecoration(
                        hintText: 'Cajas',
                        isDense: true,
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                      ),
                    ),
                  ],
                ),
              ),
          const SizedBox(height: AppSpacing.sm),
          TextButton.icon(
            onPressed: _crearClasificacionNueva,
            icon: const Icon(CupertinoIcons.add_circled, size: 16),
            label: const Text('Nueva clasificación personalizada'),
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