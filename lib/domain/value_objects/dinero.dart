/// Representa un monto monetario. Se almacena internamente en centavos
/// (entero) para evitar errores de precisión de punto flotante — la misma
/// decisión ya tomada en la capa Drift . Este es el único lugar
/// donde esa decisión "se declara" a nivel de dominio; los mappers de la
/// capa data solo convierten entre este VO y el entero de la base.
class Dinero {
  final int centavos;

  const Dinero._(this.centavos);

  factory Dinero.desdeCentavos(int centavos) {
    if (centavos < 0) {
      throw ArgumentError('Dinero no puede ser negativo: $centavos centavos');
    }
    return Dinero._(centavos);
  }

  factory Dinero.desdeDecimal(double valor) {
    if (valor < 0) {
      throw ArgumentError('Dinero no puede ser negativo: $valor');
    }
    return Dinero._((valor * 100).round());
  }

  static const Dinero cero = Dinero._(0);

  double get valorDecimal => centavos / 100;

  Dinero operator +(Dinero otro) => Dinero._(centavos + otro.centavos);

  /// Resta que nunca produce un Dinero negativo (los negativos se manejan
  /// explícitamente en los servicios de dominio que sí los permiten, ej.
  /// utilidad neta, usando int directo en vez de Dinero).
  Dinero operator -(Dinero otro) {
    final resultado = centavos - otro.centavos;
    if (resultado < 0) {
      throw ArgumentError(
          'La resta produce un monto negativo: $resultado centavos');
    }
    return Dinero._(resultado);
  }

  Dinero operator *(int factor) => Dinero._(centavos * factor);

  bool operator >(Dinero otro) => centavos > otro.centavos;
  bool operator <(Dinero otro) => centavos < otro.centavos;
  bool operator >=(Dinero otro) => centavos >= otro.centavos;
  bool operator <=(Dinero otro) => centavos <= otro.centavos;

  @override
  bool operator ==(Object other) =>
      other is Dinero && other.centavos == centavos;

  @override
  int get hashCode => centavos.hashCode;

  @override
  String toString() => valorDecimal.toStringAsFixed(2);
}
