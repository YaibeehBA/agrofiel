import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../core/theme/app_theme.dart';
import '../../core/di/providers.dart';
import '../shell/main_shell.dart';
import 'login_screen.dart';
import 'completar_perfil_screen.dart';
import 'nueva_password_screen.dart';

class AuthGate extends ConsumerWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateChangesProvider);

    return authState.when(
      loading: () => const _Cargando(),
      error: (_, _) => const LoginScreen(),
      data: (estado) {
        // El usuario abrió el enlace de recuperación de contraseña —
        // Supabase ya estableció sesión temporal solo para este propósito.
        // Se intercepta ANTES de cualquier otra evaluación de sesión/perfil.
        if (estado.event == AuthChangeEvent.passwordRecovery) {
          return const NuevaPasswordScreen();
        }

        final haySesion = estado.session != null;
        if (!haySesion) return const LoginScreen();

        final perfilAsync = ref.watch(perfilNegocioActualProvider);
        return perfilAsync.when(
          loading: () => const _Cargando(),
          error: (error, _) => _ErrorConReintentar(
            mensaje: 'No se pudo cargar tu perfil: $error',
            onReintentar: () => ref.invalidate(perfilNegocioActualProvider),
          ),
          data: (perfil) {
            if (perfil == null) return const CompletarPerfilScreen();
            return const MainShell();
          },
        );
      },
    );
  }
}

class _Cargando extends StatelessWidget {
  const _Cargando();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(color: AppColors.primario),
      ),
    );
  }
}

class _ErrorConReintentar extends StatelessWidget {
  final String mensaje;
  final VoidCallback onReintentar;
  const _ErrorConReintentar({required this.mensaje, required this.onReintentar});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(mensaje, textAlign: TextAlign.center),
              const SizedBox(height: AppSpacing.md),
              ElevatedButton(onPressed: onReintentar, child: const Text('Reintentar')),
            ],
          ),
        ),
      ),
    );
  }
}