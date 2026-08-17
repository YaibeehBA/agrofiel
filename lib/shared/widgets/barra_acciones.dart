import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

/// Una acción dentro de `BarraAcciones` — ícono + etiqueta corta + acción.
class AccionBarra {
  final IconData icono;
  final String etiqueta;
  final Color? color;
  final VoidCallback onTap;

  const AccionBarra({
    required this.icono,
    required this.etiqueta,
    required this.onTap,
    this.color,
  });
}

/// Barra horizontal de acciones rápidas — reemplaza patrones anteriores de
/// "íconos sueltos en el AppBar" o "menú desplegable escondido" por algo
/// visible de un vistazo, sin necesidad de tocar para descubrir qué hay.

class BarraAcciones extends StatelessWidget {
  final List<AccionBarra> acciones;
  const BarraAcciones({super.key, required this.acciones});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
        child: Row(
          children: acciones
              .map((a) => Expanded(
                    child: InkWell(
                      borderRadius: BorderRadius.circular(AppRadius.sm),
                      onTap: a.onTap,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: AppSpacing.sm, horizontal: AppSpacing.xs),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(a.icono,
                                size: 22, color: a.color ?? AppColors.primario),
                            const SizedBox(height: 4),
                            Text(
                              a.etiqueta,
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                    color: AppColors.textoSecundario,
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ))
              .toList(),
        ),
      ),
    );
  }
}
