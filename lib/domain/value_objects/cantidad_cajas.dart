/// Cantidad de cajas — siempre entero no negativo. Evita pasar `int` crudo
/// sin validar en casos de uso y servicios de dominio.
class CantidadCajas {
  final int valor;

  const CantidadCajas._(this.valor);

  factory CantidadCajas(int valor) {
    if (valor < 0) {
      throw ArgumentError('La cantidad de cajas no puede ser negativa: $valor');
    }
    return CantidadCajas._(valor);
  }

  static const CantidadCajas cero = CantidadCajas._(0);

  CantidadCajas operator +(CantidadCajas otra) =>
      CantidadCajas._(valor + otra.valor);

  CantidadCajas operator -(CantidadCajas otra) {
    final resultado = valor - otra.valor;
    if (resultado < 0) {
      throw ArgumentError(
          'La resta produce una cantidad de cajas negativa: $resultado');
    }
    return CantidadCajas._(resultado);
  }

  bool operator >(CantidadCajas otra) => valor > otra.valor;
  bool operator <(CantidadCajas otra) => valor < otra.valor;
  bool operator >=(CantidadCajas otra) => valor >= otra.valor;
  bool operator <=(CantidadCajas otra) => valor <= otra.valor;

  @override
  bool operator ==(Object other) =>
      other is CantidadCajas && other.valor == valor;

  @override
  int get hashCode => valor.hashCode;

  @override
  String toString() => valor.toString();
}
