import '../entities/venta.dart';
import '../entities/merma.dart';


///   cajas_cosechadas = cajas_vendidas + cajas_merma
/// (el retorno físico de la caja vacía es un evento independiente en
/// movimientos_caja, no afecta esta validación).
class ValidadorCierreLote {
  /// Devuelve true si el lote puede cerrarse. No cambia estado por sí solo
  /// — el caso de uso `CerrarLote` es quien decide aplicar el cambio.
  bool puedeCerrarse({
    required int cajasCosechadasTotal,
    required List<Venta> ventas,
    required List<Merma> mermas,
  }) {
    final cajasVendidas = ventas
        .where((v) => !v.estaAnulada)
        .fold(0, (acc, v) => acc + v.totalCajas.valor);

    final cajasMerma =
        mermas.fold(0, (acc, m) => acc + m.cantidadCajas.valor);

    return cajasCosechadasTotal == (cajasVendidas + cajasMerma);
  }

  /// Cajas del lote que aún no se han vendido ni perdido — útil para la UI
  /// (mostrar "faltan X cajas por vender antes de poder cerrar").
  int cajasPendientes({
    required int cajasCosechadasTotal,
    required List<Venta> ventas,
    required List<Merma> mermas,
  }) {
    final cajasVendidas = ventas
        .where((v) => !v.estaAnulada)
        .fold(0, (acc, v) => acc + v.totalCajas.valor);
    final cajasMerma =
        mermas.fold(0, (acc, m) => acc + m.cantidadCajas.valor);
    return cajasCosechadasTotal - cajasVendidas - cajasMerma;
  }
}
