import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../../core/theme/app_theme.dart';

/// Estado vacío: explica QUÉ está vacío, POR QUÉ puede estarlo, y QUÉ puede
/// hacer el usuario 
/// solo con "No hay datos".
class EstadoVacio extends StatelessWidget {
  final IconData icono;
  final String titulo;
  final String descripcion;
  final String? textoAccion;
  final VoidCallback? onAccion;

  const EstadoVacio({
    super.key,
    required this.icono,
    required this.titulo,
    required this.descripcion,
    this.textoAccion,
    this.onAccion,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: const BoxDecoration(
                color: AppColors.surfaceElevada,
                shape: BoxShape.circle,
              ),
              child: Icon(icono, size: 32, color: AppColors.textoSecundario),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              titulo,
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              descripcion,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: AppColors.textoSecundario),
              textAlign: TextAlign.center,
            ),
            if (textoAccion != null && onAccion != null) ...[
              const SizedBox(height: AppSpacing.lg),
              ElevatedButton(onPressed: onAccion, child: Text(textoAccion!)),
            ],
          ],
        ),
      ),
    );
  }
}

/// Estado de error: qué ocurrió, si tiene solución, y qué puede hacer el
/// usuario — nunca solo "Error" o el stack trace crudo.
class EstadoError extends StatelessWidget {
  final String titulo;
  final String descripcion;
  final VoidCallback? onReintentar;

  const EstadoError({
    super.key,
    this.titulo = 'Algo no salió bien',
    required this.descripcion,
    this.onReintentar,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: AppColors.error.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: const Icon(CupertinoIcons.exclamationmark_triangle,
                  size: 32, color: AppColors.error),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(titulo, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: AppSpacing.sm),
            Text(
              descripcion,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: AppColors.textoSecundario),
              textAlign: TextAlign.center,
            ),
            if (onReintentar != null) ...[
              const SizedBox(height: AppSpacing.lg),
              OutlinedButton(
                  onPressed: onReintentar, child: const Text('Reintentar')),
            ],
          ],
        ),
      ),
    );
  }
}

class CargandoIndicador extends StatelessWidget {
  const CargandoIndicador({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(
        color: AppColors.primario,
        strokeWidth: 2.5,
      ),
    );
  }
}
