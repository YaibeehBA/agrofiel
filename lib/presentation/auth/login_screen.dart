import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'recuperar_password_screen.dart';
import '../../core/theme/app_theme.dart';
import '../../core/di/providers.dart';
import '../../data/remote/supabase_client_provider.dart';

/// Un solo login requiere conexión (no hay forma de validar credenciales
/// offline la primera vez) — es la única pantalla de la app que depende de
/// red para funcionar, coherente con el resto siendo offline-first después
/// de autenticado.
class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _controladorEmail = TextEditingController();
  final _controladorPassword = TextEditingController();
  final _controladorNegocio = TextEditingController();

  bool _modoRegistro = false;
  bool _cargando = false;
  String? _error;
  String? _mensajeInfo;

  @override
  void dispose() {
    _controladorEmail.dispose();
    _controladorPassword.dispose();
    _controladorNegocio.dispose();
    super.dispose();
  }

  Future<void> _enviar() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _cargando = true;
      _error = null;
      _mensajeInfo = null;
    });

    try {
      if (_modoRegistro) {
        await _registrar();
      } else {
        await supabaseClient.auth.signInWithPassword(
          email: _controladorEmail.text.trim(),
          password: _controladorPassword.text,
        );
        // Si el login fue exitoso, AuthGate cambia de pantalla solo
        // (escucha authStateChangesProvider) — no hay navegación manual.
      }
    } on AuthException catch (e) {
      setState(() => _error = _mensajeAmigable(e.message));
    } catch (e) {
      setState(() => _error = 'Algo no salió bien. Intenta de nuevo.');
    } finally {
      if (mounted) setState(() => _cargando = false);
    }
  }

  Future<void> _registrar() async {
    final respuesta = await supabaseClient.auth.signUp(
      email: _controladorEmail.text.trim(),
      password: _controladorPassword.text,
      emailRedirectTo: 'io.supabase.agrofield://login-callback/',
    );

    if (respuesta.session == null) {
      // El proyecto de Supabase pide confirmación por correo — no hay
      // sesión activa todavía, así que tampoco se puede crear el perfil de
      // negocio (necesita auth.uid() vigente). Se crea la primera vez que
      // el usuario inicie sesión ya confirmado — ver nota en AuthGate.
      setState(() {
        _mensajeInfo =
            'Cuenta creada. Revisa tu correo para confirmarla y luego inicia sesión.';
        _modoRegistro = false;
      });
      return;
    }

    // Confirmación automática habilitada en el proyecto — ya hay sesión,
    // se puede crear el perfil de negocio de una vez.
    await ref
        .read(registrarPerfilNegocioProvider)
        .ejecutar(nombreNegocio: _controladorNegocio.text.trim());
    ref.invalidate(perfilNegocioActualProvider);
  }

  String _mensajeAmigable(String mensajeOriginal) {
    final m = mensajeOriginal.toLowerCase();
    if (m.contains('invalid login credentials')) {
      return 'Correo o contraseña incorrectos.';
    }
    if (m.contains('user already registered')) {
      return 'Ya existe una cuenta con ese correo — inicia sesión en vez de registrarte.';
    }
    if (m.contains('password should be at least')) {
      return 'La contraseña debe tener al menos 6 caracteres.';
    }
    return mensajeOriginal;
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
                  Center(
                    child: ClipOval(
                      child: Image.asset(
                        'assets/icon/icon.png',
                        width: 96,
                        height: 96,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'AgroField',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.displayMedium,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    _modoRegistro ? 'Crea tu cuenta' : 'Inicia sesión',
                    textAlign: TextAlign.center,
                    style: Theme.of(context)
                        .textTheme
                        .bodyLarge
                        ?.copyWith(color: AppColors.textoSecundario),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  if (_modoRegistro) ...[
                    TextFormField(
                      controller: _controladorNegocio,
                      textCapitalization: TextCapitalization.sentences,
                      decoration:
                          const InputDecoration(hintText: 'Nombre de tu negocio'),
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? 'Ponle un nombre a tu negocio'
                          : null,
                    ),
                    const SizedBox(height: AppSpacing.md),
                  ],
                  TextFormField(
                    controller: _controladorEmail,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(hintText: 'Correo electrónico'),
                    validator: (v) => (v == null || !v.contains('@'))
                        ? 'Ingresa un correo válido'
                        : null,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  TextFormField(
                    controller: _controladorPassword,
                    obscureText: true,
                    decoration: const InputDecoration(hintText: 'Contraseña'),
                    validator: (v) => (v == null || v.length < 6)
                        ? 'Mínimo 6 caracteres'
                        : null,
                  ),
                  if (_error != null) ...[
                    const SizedBox(height: AppSpacing.md),
                    Text(_error!,
                        style: const TextStyle(color: AppColors.error),
                        textAlign: TextAlign.center),
                  ],
                  if (_mensajeInfo != null) ...[
                    const SizedBox(height: AppSpacing.md),
                    Text(_mensajeInfo!,
                        style: const TextStyle(color: AppColors.primario),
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
                        : Text(_modoRegistro ? 'Crear cuenta' : 'Iniciar sesión'),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  TextButton(
                    onPressed: _cargando
                        ? null
                        : () => setState(() {
                              _modoRegistro = !_modoRegistro;
                              _error = null;
                              _mensajeInfo = null;
                            }),
                    child: Text(
                      _modoRegistro
                          ? '¿Ya tienes cuenta? Inicia sesión'
                          : '¿No tienes cuenta? Crea una',
                    ),
                  ),
                  if (!_modoRegistro)
                    TextButton(
                      onPressed: _cargando
                          ? null
                          : () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => const RecuperarPasswordScreen()),
                              ),
                      child: const Text('¿Olvidaste tu contraseña?'),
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