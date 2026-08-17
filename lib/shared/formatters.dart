import 'package:intl/intl.dart';
import 'package:agrofield_app/domain/value_objects/dinero.dart';

/// Formato de dinero consistente en toda la app: "$1,240.50". No asumimos
/// una moneda específica en el símbolo (el negocio no especificó una) —
/// se usa "$" genérico, ajustable centralizadamente aquí si en el futuro
/// se necesita mostrar el código de moneda (USD, etc.).
String formatearDinero(Dinero d) {
  final formato = NumberFormat.currency(locale: 'es', symbol: r'$');
  return formato.format(d.valorDecimal);
}

String formatearDineroDouble(double valor) {
  final formato = NumberFormat.currency(locale: 'es', symbol: r'$');
  return formato.format(valor);
}

String formatearFecha(DateTime fecha) {
  return DateFormat('d MMM yyyy', 'es').format(fecha);
}

String formatearFechaCorta(DateTime fecha) {
  return DateFormat('d MMM', 'es').format(fecha);
}

String formatearPorcentaje(double valor) {
  return '${valor.toStringAsFixed(1)}%';
}
