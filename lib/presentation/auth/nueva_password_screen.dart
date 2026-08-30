import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../core/theme/app_theme.dart';
import '../../data/remote/supabase_client_provider.dart';

/// Se muestra cuando AuthGate detecta el evento `passwordRecovery` (el
/// usuario abrió el enlace desde su correo). En este punto Supabase ya
/// estableció una sesión temporal válida solo para cambiar la contraseña
/// — updateUser() es lo único que debe hacerse aquí.
class NuevaPasswordScreen extends StatefulWidget {
  const NuevaPasswordScreen({super.key});

  @override
  State<NuevaPasswordScreen> createState() => _NuevaPasswordScreenState();
}

class _NuevaPasswordScreenState extends State<NuevaPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _controladorPassword = TextEditingController();
  final _controladorConfirmar = TextEditingController();
  bool _guardando = false;
  String? _error;

  @override
  void dispose() {
    _controladorPassword.dispose();
    _controladorConfirmar.dispose();
    super.dispose();
  }

  Future<void> _guardar() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _guardando = true;
      _error = null;
    });
    try {
      await supabaseClient.auth.updateUser(
        UserAttributes(password: _controladorPassword.text),
      );
      // No hay navegación manual — al actualizar la contraseña la sesión
      // pasa a ser una sesión normal, AuthGate deja de recibir el evento
      // passwordRecovery y reacciona solo (evalúa sesión + perfil, igual
      // que cualquier login normal).
    } on AuthException catch (e) {
      setState(() => _error = e.message);
    } catch (e) {
      setState(() => _error = 'No se pudo actualizar. Intenta de nuevo.');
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
                  const Icon(CupertinoIcons.lock_rotation,
                      size: 44, color: AppColors.primario),
                  const SizedBox(height: AppSpacing.md),
                  Text('Crea tu nueva contraseña',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.headlineLarge),
                  const SizedBox(height: AppSpacing.xl),
                  TextFormField(
                    controller: _controladorPassword,
                    obscureText: true,
                    decoration:
                        const InputDecoration(hintText: 'Nueva contraseña'),
                    validator: (v) =>
                        (v == null || v.length < 6) ? 'Mínimo 6 caracteres' : null,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  TextFormField(
                    controller: _controladorConfirmar,
                    obscureText: true,
                    decoration:
                        const InputDecoration(hintText: 'Confirma la contraseña'),
                    validator: (v) => v != _controladorPassword.text
                        ? 'Las contraseñas no coinciden'
                        : null,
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
                        : const Text('Guardar contraseña'),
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