import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_theme.dart';
import '../../core/di/providers.dart';

/// Se muestra solo si el usuario está autenticado pero nunca terminó de
/// crear su negocio (confirmó el correo y volvió sin completar el
/// registro) — ver `ResolverPerfilNegocio` y `AuthGate`.
class CompletarPerfilScreen extends ConsumerStatefulWidget {
  const CompletarPerfilScreen({super.key});

  @override
  ConsumerState<CompletarPerfilScreen> createState() =>
      _CompletarPerfilScreenState();
}

class _CompletarPerfilScreenState extends ConsumerState<CompletarPerfilScreen> {
  final _formKey = GlobalKey<FormState>();
  final _controlador = TextEditingController();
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
          .read(registrarPerfilNegocioProvider)
          .ejecutar(nombreNegocio: _controlador.text.trim());
      ref.invalidate(perfilNegocioActualProvider);
      // No hay navegación manual — AuthGate reacciona solo cuando
      // perfilNegocioActualProvider deja de ser null.
    } catch (e) {
      setState(() => _error = 'No se pudo guardar. Intenta de nuevo.');
    } finally {
      if (mounted) setState(() => _guardando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(CupertinoIcons.building_2_fill,
                      size: 44, color: AppColors.primario),
                  const SizedBox(height: AppSpacing.md),
                  Text('Un último paso',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.headlineLarge),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Nunca terminaste de ponerle nombre a tu negocio.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(color: AppColors.textoSecundario),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  TextFormField(
                    controller: _controlador,
                    autofocus: true,
                    textCapitalization: TextCapitalization.sentences,
                    decoration:
                        const InputDecoration(hintText: 'Nombre de tu negocio'),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Requerido' : null,
                  ),
                  if (_error != null) ...[
                    const SizedBox(height: AppSpacing.md),
                    Text(_error!,
                        style: const TextStyle(color: AppColors.error),
                        textAlign: TextAlign.center),
                  ],
                  const SizedBox(height: AppSpacing.lg),
                  ElevatedButton(
                    onPressed: _guardando ? null : _guardar,
                    child: _guardando
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                                strokeWidth: 2, color: AppColors.background),
                          )
                        : const Text('Continuar'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
