import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

/// Firma visual de AgroField. Un anillo radial que muestra, de un vistazo,
/// cuánto de lo cosechado ya se vendió (verde) o se perdió en merma
/// (terracota/error) — como los anillos de crecimiento de un árbol, pero
/// para el ciclo de vida de un lote. Se usa en tarjetas de lote y en el
/// resumen de invernadero, siempre con el mismo significado de color, para
/// que el usuario aprenda a leerlo una sola vez y lo reconozca en toda la
/// app.
class AnilloCosecha extends StatelessWidget {
  final int cajasCosechadas;
  final int cajasVendidas;
  final int cajasMerma;
  final double tamano;
  final Widget? centro;

  const AnilloCosecha({
    super.key,
    required this.cajasCosechadas,
    required this.cajasVendidas,
    required this.cajasMerma,
    this.tamano = 64,
    this.centro,
  });

  @override
  Widget build(BuildContext context) {
    final total = cajasCosechadas > 0 ? cajasCosechadas : 1;
    final fraccionVendida = (cajasVendidas / total).clamp(0.0, 1.0);
    final fraccionMerma = (cajasMerma / total).clamp(0.0, 1.0 - fraccionVendida);

    return SizedBox(
      width: tamano,
      height: tamano,
      child: CustomPaint(
        painter: _AnilloCosechaPainter(
          fraccionVendida: fraccionVendida,
          fraccionMerma: fraccionMerma,
        ),
        child: centro != null ? Center(child: centro) : null,
      ),
    );
  }
}

class _AnilloCosechaPainter extends CustomPainter {
  final double fraccionVendida;
  final double fraccionMerma;

  _AnilloCosechaPainter({
    required this.fraccionVendida,
    required this.fraccionMerma,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final centro = size.center(Offset.zero);
    final radio = size.width / 2 - 4;
    const grosor = 5.0;
    const inicio = -math.pi / 2; // 12 en punto

    final pistaPaint = Paint()
      ..color = AppColors.borde
      ..style = PaintingStyle.stroke
      ..strokeWidth = grosor
      ..strokeCap = StrokeCap.round;
    canvas.drawCircle(centro, radio, pistaPaint);

    final vendidaPaint = Paint()
      ..color = AppColors.primario
      ..style = PaintingStyle.stroke
      ..strokeWidth = grosor
      ..strokeCap = StrokeCap.round;
    final anguloVendida = 2 * math.pi * fraccionVendida;
    if (anguloVendida > 0) {
      canvas.drawArc(
        Rect.fromCircle(center: centro, radius: radio),
        inicio,
        anguloVendida,
        false,
        vendidaPaint,
      );
    }

    final mermaPaint = Paint()
      ..color = AppColors.error
      ..style = PaintingStyle.stroke
      ..strokeWidth = grosor
      ..strokeCap = StrokeCap.round;
    final anguloMerma = 2 * math.pi * fraccionMerma;
    if (anguloMerma > 0) {
      canvas.drawArc(
        Rect.fromCircle(center: centro, radius: radio),
        inicio + anguloVendida,
        anguloMerma,
        false,
        mermaPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _AnilloCosechaPainter oldDelegate) =>
      oldDelegate.fraccionVendida != fraccionVendida ||
      oldDelegate.fraccionMerma != fraccionMerma;
}
