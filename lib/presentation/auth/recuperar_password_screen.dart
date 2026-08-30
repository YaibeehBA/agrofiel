import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../core/theme/app_theme.dart';
import '../../data/remote/supabase_client_provider.dart';

/// Pantalla independiente de AuthGate — se abre con Navigator.push desde
/// LoginScreen, no reacciona a authStateChangesProvider (todavía no hay
/// sesión). Solo pide el correo y dispara el envío del enlace; el resto
/// del flujo (escribir la nueva contraseña) ocurre en NuevaPasswordScreen,
/// que AuthGate muestra solo cuando detecta el evento `passwordRecovery`
/// al abrir el enlace del correo.
class RecuperarPasswordScreen extends StatefulWidget {
  const RecuperarPasswordScreen({super.key});

  @override
  State<RecuperarPasswordScreen> createState() =>
      _RecuperarPasswordScreenState();
}

class _RecuperarPasswordScreenState extends State<RecuperarPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _controladorEmail = TextEditingController();
  bool _cargando = false;
  String? _error;
  bool _enviado = false;

  @override
  void dispose() {
    _controladorEmail.dispose();
    super.dispose();
  }

  Future<void> _enviar() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _cargando = true;
      _error = null;
    });
    try {
      await supabaseClient.auth.resetPasswordForEmail(
        _controladorEmail.text.trim(),
        redirectTo: 'io.supabase.agrofield://login-callback/',
      );
      setState(() => _enviado = true);
    } on AuthException catch (e) {
      setState(() => _error = e.message);
    } catch (e) {
      setState(() => _error = 'Algo no salió bien. Intenta de nuevo.');
    } finally {
      if (mounted) setState(() => _cargando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Recuperar contraseña')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: _enviado ? _mensajeEnviado() : _formulario(),
          ),
        ),
      ),
    );
  }

  Widget _mensajeEnviado() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(CupertinoIcons.checkmark_seal_fill,
            size: 48, color: AppColors.primario),
        const SizedBox(height: AppSpacing.md),
        Text('Revisa tu correo',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineLarge),
        const SizedBox(height: AppSpacing.xs),
        Text(
          'Te enviamos un enlace a ${_controladorEmail.text.trim()} para crear una nueva contraseña.',
          textAlign: TextAlign.center,
          style: Theme.of(context)
              .textTheme
              .bodyMedium
              ?.copyWith(color: AppColors.textoSecundario),
        ),
        const SizedBox(height: AppSpacing.lg),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Volver a iniciar sesión'),
        ),
      ],
    );
  }

  Widget _formulario() {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Icon(CupertinoIcons.lock_rotation,
              size: 44, color: AppColors.primario),
          const SizedBox(height: AppSpacing.md),
          Text('¿Olvidaste tu contraseña?',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineLarge),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Ingresa tu correo y te enviamos un enlace para crear una nueva.',
            textAlign: TextAlign.center,
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(color: AppColors.textoSecundario),
          ),
          const SizedBox(height: AppSpacing.xl),
          TextFormField(
            controller: _controladorEmail,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(hintText: 'Correo electrónico'),
            validator: (v) =>
                (v == null || !v.contains('@')) ? 'Ingresa un correo válido' : null,
          ),
          if (_error != null) ...[
            const SizedBox(height: AppSpacing.md),
            Text(_error!,
                style: const TextStyle(color: AppColors.error),
                textAlign: TextAlign.center),
          ],
          const SizedBox(height: AppSpacing.lg),
          ElevatedButton(
            onPressed: _cargando ? null : _enviar,
            child: _cargando
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                        strokeWidth: 2, color: AppColors.background),
                  )
                : const Text('Enviar enlace'),
          ),
        ],
      ),
    );
  }
}