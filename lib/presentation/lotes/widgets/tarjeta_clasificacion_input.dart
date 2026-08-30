import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../../../core/theme/app_theme.dart';

/// Fila reutilizable de "clasificación + campo(s) de captura", usada en
/// RegistrarCosechaScreen (1 campo: cajas) y RegistrarVentaScreen (2
/// campos: cajas + precio). Si `deshabilitada` es true, los campos se
/// reemplazan por `mensajeDeshabilitada` y toda la tarjeta se atenúa —
/// pensado para el caso "0 disponibles", donde no debe quedar ninguna
/// apariencia de que se puede interactuar con ella.
class TarjetaClasificacionInput extends StatelessWidget {
  final String nombre;
  final String? etiqueta;
  final Color? colorEtiqueta;
  final bool deshabilitada;
  final String mensajeDeshabilitada;
  final List<Widget> campos;

  const TarjetaClasificacionInput({
    super.key,
    required this.nombre,
    this.etiqueta,
    this.colorEtiqueta,
    this.deshabilitada = false,
    this.mensajeDeshabilitada = 'No disponible',
    required this.campos,
  });

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: deshabilitada ? 0.45 : 1.0,
      child: Container(
        padding:
            const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 10),
        decoration: BoxDecoration(
          color: deshabilitada
              ? AppColors.surfaceElevada.withValues(alpha: 0.5)
              : AppColors.surfaceElevada,
          borderRadius: BorderRadius.circular(AppRadius.sm),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              flex: 5,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(nombre,
                            style: Theme.of(context).textTheme.bodyMedium,
                            overflow: TextOverflow.ellipsis),
                      ),
                      if (deshabilitada) ...[
                        const SizedBox(width: 6),
                        const Icon(CupertinoIcons.xmark_circle_fill,
                            size: 13, color: AppColors.textoSecundario),
                      ],
                    ],
                  ),
                  if (etiqueta != null)
                    Text(
                      etiqueta!,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: colorEtiqueta ?? AppColors.textoSecundario),
                    ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.xs),
            if (deshabilitada)
              Expanded(
                flex: campos.length * 4,
                child: Text(
                  mensajeDeshabilitada,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                      color: AppColors.textoSecundario,
                      fontStyle: FontStyle.italic,
                      fontSize: 13),
                ),
              )
            else
              for (var i = 0; i < campos.length; i++) ...[
                if (i > 0) const SizedBox(width: AppSpacing.xs),
                Expanded(flex: 4, child: campos[i]),
              ],
          ],
        ),
      ),
    );
  }
}