import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:agrofield_app/domain/value_objects/enums.dart';
import '../../core/theme/app_theme.dart';
import '../../core/di/providers.dart';
import '../../shared/widgets/estados.dart';
import '../sectores/sectores_providers.dart';
import '../lotes/lotes_providers.dart';
import '../gastos/gastos_mano_obra_providers.dart';

/// Reutilizable desde Sector (mano de obra pre-cosecha, ej. fumigar) y
/// desde Lote (mano de obra post-cosecha). Misma regla de exclusividad
/// sectorId/loteId que `RegistrarGastoScreen`.
class RegistrarPagoManoObraScreen extends ConsumerStatefulWidget {
  final String sectorId;
  final String? loteId;
  const RegistrarPagoManoObraScreen(
      {super.key, required this.sectorId, this.loteId});

  @override
  ConsumerState<RegistrarPagoManoObraScreen> createState() =>
      _RegistrarPagoManoObraScreenState();
}

class _RegistrarPagoManoObraScreenState
    extends ConsumerState<RegistrarPagoManoObraScreen> {
  final _formKey = GlobalKey<FormState>();
  String? _trabajadorId;
  String? _actividadId;
  ModalidadPago _modalidad = ModalidadPago.jornalCompleto;
  DateTime _fecha = DateTime.now();
  final _controladorCantidad = TextEditingController(text: '1');
  final _controladorValorUnitario = TextEditingController();
  bool _guardando = false;
  String? _error;

  @override
  void dispose() {
    _controladorCantidad.dispose();
    _controladorValorUnitario.dispose();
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
    if (_trabajadorId == null) {
      setState(() => _error = 'Selecciona el trabajador');
      return;
    }
    if (_actividadId == null) {
      setState(() => _error = 'Selecciona la actividad');
      return;
    }
    final cantidad = double.tryParse(_controladorCantidad.text.trim());
    final valorUnitario = double.tryParse(_controladorValorUnitario.text.trim());
    if (cantidad == null || cantidad <= 0) {
      setState(() => _error = 'Ingresa una cantidad válida');
      return;
    }
    if (valorUnitario == null || valorUnitario < 0) {
      setState(() => _error = 'Ingresa un valor válido');
      return;
    }

    setState(() {
      _guardando = true;
      _error = null;
    });

    try {
      await ref.read(registrarPagoManoObraProvider).ejecutar(
            trabajadorId: _trabajadorId!,
            actividadId: _actividadId!,
            sectorId: widget.loteId == null ? widget.sectorId : null,
            loteId: widget.loteId,
            modalidad: _modalidad,
            cantidad: cantidad,
            valorUnitario: valorUnitario,
            fecha: _fecha,
          );
      ref.invalidate(resumenSectorProvider(widget.sectorId));
      if (widget.loteId != null) {
        ref.invalidate(rentabilidadLoteProvider(widget.loteId!));
        ref.invalidate(pagosPorLoteProvider(widget.loteId!));
      } else {
        ref.invalidate(pagosPorSectorProvider(widget.sectorId));
      }
      if (mounted) Navigator.of(context).pop();
    } catch (e) {
      setState(() => _error = 'No se pudo registrar el pago. Intenta de nuevo.');
    } finally {
      if (mounted) setState(() => _guardando = false);
    }
  }

  String _etiquetaModalidad(ModalidadPago m) {
    switch (m) {
      case ModalidadPago.jornalCompleto:
        return 'Dia completo';
      case ModalidadPago.medioJornal:
        return 'Medio dia';
      case ModalidadPago.porHoras:
        return 'Por horas';
      case ModalidadPago.porTarea:
        return 'Por tarea';
    }
  }

  @override
  Widget build(BuildContext context) {
    final trabajadoresAsync = ref.watch(trabajadoresActivosProvider);
    final actividadesAsync = ref.watch(actividadesActivasProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Registrar mano de obra')),
      body: trabajadoresAsync.when(
        loading: () => const CargandoIndicador(),
        error: (_, _) => EstadoError(
          descripcion: 'No se pudieron cargar los trabajadores.',
          onReintentar: () => ref.invalidate(trabajadoresActivosProvider),
        ),
        data: (trabajadores) => actividadesAsync.when(
          loading: () => const CargandoIndicador(),
          error: (_, _) => EstadoError(
            descripcion: 'No se pudieron cargar las actividades.',
            onReintentar: () => ref.invalidate(actividadesActivasProvider),
          ),
          data: (actividades) => Form(
            key: _formKey,
            child: ListView(
              padding: const EdgeInsets.all(AppSpacing.md),
              children: [
                Text('Trabajador', style: Theme.of(context).textTheme.labelLarge),
                const SizedBox(height: AppSpacing.sm),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue: _trabajadorId,
                        hint: const Text('Selecciona un trabajador'),
                        isExpanded: true,
                        items: trabajadores
                            .map((t) => DropdownMenuItem(
                                value: t.sync.id, child: Text(t.nombre)))
                            .toList(),
                        onChanged: (valor) => setState(() => _trabajadorId = valor),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    IconButton.filled(
                      icon: const Icon(CupertinoIcons.add, size: 18),
                      tooltip: 'Nuevo trabajador',
                      onPressed: () async {
                        final nombre =
                            await _pedirTexto(context, 'Nombre del trabajador');
                        if (nombre == null || nombre.trim().isEmpty) return;
                        final creado = await ref
                            .read(crearTrabajadorProvider)
                            .ejecutar(nombre: nombre.trim());
                        ref.invalidate(trabajadoresActivosProvider);
                        await ref.read(trabajadoresActivosProvider.future);
                        if (!mounted) return;
                        setState(() => _trabajadorId = creado.sync.id);
                      },
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                Text('Actividad', style: Theme.of(context).textTheme.labelLarge),
                const SizedBox(height: AppSpacing.sm),
                Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue: _actividadId,
                        hint: const Text('Selecciona una actividad'),
                        isExpanded: true,
                        items: actividades
                            .map((a) => DropdownMenuItem(
                                value: a.sync.id, child: Text(a.nombre)))
                            .toList(),
                        onChanged: (valor) => setState(() => _actividadId = valor),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    IconButton.filled(
                      icon: const Icon(CupertinoIcons.add, size: 18),
                      tooltip: 'Nueva actividad',
                      onPressed: () async {
                        final nombre =
                            await _pedirTexto(context, 'Nombre de la actividad');
                        if (nombre == null || nombre.trim().isEmpty) return;
                        final creada = await ref
                            .read(crearActividadPersonalizadaProvider)
                            .ejecutar(nombre: nombre.trim());
                        ref.invalidate(actividadesActivasProvider);
                        await ref.read(actividadesActivasProvider.future);
                        if (!mounted) return;
                        setState(() => _actividadId = creada.sync.id);
                      },
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                Text('Modalidad de pago',
                    style: Theme.of(context).textTheme.labelLarge),
                const SizedBox(height: AppSpacing.sm),
                DropdownButtonFormField<ModalidadPago>(
                  initialValue: _modalidad,
                  isExpanded: true,
                  items: ModalidadPago.values
                      .map((m) => DropdownMenuItem(
                          value: m, child: Text(_etiquetaModalidad(m))))
                      .toList(),
                  onChanged: (valor) {
                    if (valor != null) setState(() => _modalidad = valor);
                  },
                ),
                const SizedBox(height: AppSpacing.lg),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _modalidad == ModalidadPago.porHoras
                                ? 'Horas'
                                : _modalidad == ModalidadPago.porTarea
                                    ? 'Tareas'
                                    : 'Jornales',
                            style: Theme.of(context).textTheme.labelLarge,
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          TextFormField(
                            controller: _controladorCantidad,
                            keyboardType: const TextInputType.numberWithOptions(
                                decimal: true),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Valor unitario',
                              style: Theme.of(context).textTheme.labelLarge),
                          const SizedBox(height: AppSpacing.sm),
                          TextFormField(
                            controller: _controladorValorUnitario,
                            keyboardType: const TextInputType.numberWithOptions(
                                decimal: true),
                            decoration: const InputDecoration(hintText: 'Ej. 15.00'),
                          ),
                        ],
                      ),
                    ),
                  ],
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
                        : const Text('Registrar pago'),
                  ),
                ),
              ],
            ),
          ),
        ),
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
