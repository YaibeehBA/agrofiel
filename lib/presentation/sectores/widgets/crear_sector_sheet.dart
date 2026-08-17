import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/di/providers.dart';
import '../../../core/theme/app_theme.dart';
import '../sectores_providers.dart';

Future<void> mostrarCrearSectorSheet(BuildContext context, WidgetRef ref) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.surface,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg)),
    ),
    builder: (context) => const _CrearSectorSheet(),
  );
}

class _CrearSectorSheet extends ConsumerStatefulWidget {
  const _CrearSectorSheet();

  @override
  ConsumerState<_CrearSectorSheet> createState() => _CrearSectorSheetState();
}

class _CrearSectorSheetState extends ConsumerState<_CrearSectorSheet> {
  final _controlador = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _guardando = false;
  String? _error;

  @override
  void dispose() {
    _controlador.dispose();
    super.dispose();
  }

  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _guardando = true;
      _error = null;
    });
    try {
      await ref
          .read(crearSectorProvider)
          .ejecutar(nombre: _controlador.text.trim());
      ref.invalidate(sectoresActivosProvider);
      if (mounted) Navigator.of(context).pop();
    } catch (e) {
      setState(() {
        _error = 'No se pudo crear el invernadero. Intenta de nuevo.';
      });
    } finally {
      if (mounted) setState(() => _guardando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: AppSpacing.lg,
        right: AppSpacing.lg,
        top: AppSpacing.lg,
        bottom: MediaQuery.of(context).viewInsets.bottom + AppSpacing.lg,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Nuevo invernadero', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: AppSpacing.xs),
            Text(
              'Dale un nombre que reconozcas fácilmente, por ejemplo "Invernadero 1" o el nombre del sector.',
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: AppColors.textoSecundario),
            ),
            const SizedBox(height: AppSpacing.lg),
            TextFormField(
              controller: _controlador,
              autofocus: true,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(hintText: 'Nombre del invernadero'),
              validator: (valor) {
                if (valor == null || valor.trim().isEmpty) {
                  return 'Ponle un nombre al invernadero';
                }
                return null;
              },
              onFieldSubmitted: (_) => _guardar(),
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
                    : const Text('Crear invernadero'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
