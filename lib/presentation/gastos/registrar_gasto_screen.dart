import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_theme.dart';
import '../../core/di/providers.dart';
import '../../shared/widgets/estados.dart';
import '../sectores/sectores_providers.dart';
import '../lotes/lotes_providers.dart';
import 'gastos_mano_obra_providers.dart';

/// Reutilizable desde `SectorDetailScreen` (gasto de invernadero, sin lote
/// — ej. fumigación pre-cosecha) y desde `LoteDetailScreen` (gasto ya
/// asignado a un lote cosechado). Exactamente uno de `loteId`/`sectorId`
/// queda seteado al guardar — nunca ambos, para no duplicar el gasto entre
/// el resumen del lote y el del sector (ver nota en
/// `GenerarReporteResumenSector`).
class RegistrarGastoScreen extends ConsumerStatefulWidget {
  final String sectorId;
  final String? loteId;
  const RegistrarGastoScreen({super.key, required this.sectorId, this.loteId});

  @override
  ConsumerState<RegistrarGastoScreen> createState() =>
      _RegistrarGastoScreenState();
}

class _RegistrarGastoScreenState extends ConsumerState<RegistrarGastoScreen> {
  final _formKey = GlobalKey<FormState>();
  String? _categoriaId;
  DateTime _fecha = DateTime.now();
  final _controladorMonto = TextEditingController();
  final _controladorDescripcion = TextEditingController();
  bool _guardando = false;
  String? _error;

  @override
  void dispose() {
    _controladorMonto.dispose();
    _controladorDescripcion.dispose();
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
    if (_categoriaId == null) {
      setState(() => _error = 'Selecciona una categoría de gasto');
      return;
    }
    final monto = double.tryParse(_controladorMonto.text.trim());
    if (monto == null || monto < 0) {
      setState(() => _error = 'Ingresa un monto válido');
      return;
    }

    setState(() {
      _guardando = true;
      _error = null;
    });

    try {
      await ref.read(registrarGastoProvider).ejecutar(
            categoriaId: _categoriaId!,
            sectorId: widget.loteId == null ? widget.sectorId : null,
            loteId: widget.loteId,
            descripcion: _controladorDescripcion.text.trim().isEmpty
                ? null
                : _controladorDescripcion.text.trim(),
            monto: monto,
            fecha: _fecha,
          );
      ref.invalidate(resumenSectorProvider(widget.sectorId));
      if (widget.loteId != null) {
        ref.invalidate(rentabilidadLoteProvider(widget.loteId!));
        ref.invalidate(gastosPorLoteProvider(widget.loteId!));
      } else {
        ref.invalidate(gastosPorSectorProvider(widget.sectorId));
      }
      if (mounted) Navigator.of(context).pop();
    } catch (e) {
      setState(() => _error = 'No se pudo registrar el gasto. Intenta de nuevo.');
    } finally {
      if (mounted) setState(() => _guardando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final categoriasAsync = ref.watch(categoriasGastoActivasProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Registrar gasto')),
      body: categoriasAsync.when(
        loading: () => const CargandoIndicador(),
        error: (_, _) => EstadoError(
          descripcion: 'No se pudieron cargar las categorías.',
          onReintentar: () => ref.invalidate(categoriasGastoActivasProvider),
        ),
        data: (categorias) => Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.md),
            children: [
              Text('Categoría', style: Theme.of(context).textTheme.labelLarge),
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      initialValue: _categoriaId,
                      hint: const Text('Selecciona una categoría'),
                      isExpanded: true,
                      items: categorias
                          .map((c) => DropdownMenuItem(
                              value: c.sync.id, child: Text(c.nombre)))
                          .toList(),
                      onChanged: (valor) => setState(() => _categoriaId = valor),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  IconButton.filled(
                    icon: const Icon(CupertinoIcons.add, size: 18),
                    tooltip: 'Nueva categoría',
                    onPressed: () async {
                      final nombre =
                          await _pedirTexto(context, 'Nombre de la categoría');
                      if (nombre == null || nombre.trim().isEmpty) return;
                      final creada = await ref
                          .read(crearCategoriaGastoProvider)
                          .ejecutar(nombre: nombre.trim());
                      ref.invalidate(categoriasGastoActivasProvider);
                      await ref.read(categoriasGastoActivasProvider.future);
                      if (!mounted) return;
                      setState(() => _categoriaId = creada.sync.id);
                    },
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              Text('Monto', style: Theme.of(context).textTheme.labelLarge),
              const SizedBox(height: AppSpacing.sm),
              TextFormField(
                controller: _controladorMonto,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(hintText: 'Ej. 45.50'),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text('Descripción (opcional)',
                  style: Theme.of(context).textTheme.labelLarge),
              const SizedBox(height: AppSpacing.sm),
              TextFormField(
                controller: _controladorDescripcion,
                decoration: const InputDecoration(hintText: 'Ej. fungicida'),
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
                      : const Text('Registrar gasto'),
                ),
              ),
            ],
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
