import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';

/// Definición de una columna del modal de resumen (nombre + cómo alinear
/// tanto el encabezado como las celdas de esa columna).
class ColumnaResumen {
  final String etiqueta;
  final int flex;
  final TextAlign alineacion;
  const ColumnaResumen(this.etiqueta,
      {this.flex = 1, this.alineacion = TextAlign.left});
}

/// Modal genérico de "revisa antes de confirmar", usado por
/// RegistrarVentaScreen (4 columnas: clasif/cantidad/precio/subtotal) y
/// RegistrarCosechaScreen (2 columnas: clasif/cantidad). Cancelar no
/// registra nada — el usuario vuelve al formulario tal como lo dejó.
class ModalResumenRegistro {
  static Future<bool?> mostrar(
    BuildContext context, {
    required String titulo,
    required String nota,
    required List<ColumnaResumen> columnas,
    required List<List<Widget>> filas,
    required String etiquetaTotal,
    required String valorTotal,
    String textoConfirmar = 'Confirmar',
    String textoCancelar = 'Cancelar, corregir',
  }) {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: Text(titulo),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                nota,
                style: Theme.of(context)
                    .textTheme
                    .labelSmall
                    ?.copyWith(color: AppColors.textoSecundario),
              ),
              const SizedBox(height: AppSpacing.md),
              Row(
                children: [
                  for (final c in columnas)
                    Expanded(
                      flex: c.flex,
                      child: Text(
                        c.etiqueta,
                        textAlign: c.alineacion,
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: AppColors.textoSecundario,
                            fontWeight: FontWeight.w700),
                      ),
                    ),
                ],
              ),
              const Divider(height: 16),
              for (final fila in filas)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5),
                  child: Row(
                    children: [
                      for (var i = 0; i < fila.length; i++)
                        Expanded(flex: columnas[i].flex, child: fila[i]),
                    ],
                  ),
                ),
              const Divider(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(etiquetaTotal, style: Theme.of(context).textTheme.titleMedium),
                  Text(
                    valorTotal,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700, color: AppColors.primario),
                  ),
                ],
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(textoCancelar),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(textoConfirmar),
          ),
        ],
      ),
    );
  }
}