import 'package:test/test.dart';
import 'package:agrofield_app/domain/services/calculadora_inventario_cajas.dart';
import 'package:agrofield_app/domain/entities/movimiento_caja.dart';
import 'package:agrofield_app/domain/value_objects/sync_metadata.dart';
import 'package:agrofield_app/domain/value_objects/enums.dart';

SyncMetadata _sync(String id) => SyncMetadata(
      id: id,
      tenantId: 'tenant-1',
      creadoEn: DateTime(2026, 1, 1),
      actualizadoEn: DateTime(2026, 1, 1),
    );

MovimientoCaja _mov(String id, TipoMovimientoCaja tipo, int cantidad) =>
    MovimientoCaja(
      sync: _sync(id),
      tipoMovimiento: tipo,
      cantidad: cantidad,
      fecha: DateTime(2026, 1, 1),
    );

void main() {
  final calculadora = CalculadoraInventarioCajas();

  test('calcula disponibles/ocupadas tras compra y cosecha', () {
    final movimientos = [
      _mov('m1', TipoMovimientoCaja.entradaCompra, 100),
      _mov('m2', TipoMovimientoCaja.salidaCosecha, 40),
    ];

    final resumen = calculadora.calcular(movimientos);

    expect(resumen.cajasDisponibles, 60);
    expect(resumen.cajasOcupadas, 40);
    expect(resumen.cajasDanadas, 0);
  });

  test('merma retorna la caja vacía a disponibles', () {
    final movimientos = [
      _mov('m1', TipoMovimientoCaja.entradaCompra, 100),
      _mov('m2', TipoMovimientoCaja.salidaCosecha, 40),
      _mov('m3', TipoMovimientoCaja.retornoMerma, 10),
    ];

    final resumen = calculadora.calcular(movimientos);

    expect(resumen.cajasDisponibles, 70); // 100 - 40 + 10
    expect(resumen.cajasOcupadas, 30); // 40 - 10
  });

  test('caja dañada es descarte permanente, sin reparación', () {
    final movimientos = [
      _mov('m1', TipoMovimientoCaja.entradaCompra, 100),
      _mov('m2', TipoMovimientoCaja.danada, 5),
    ];

    final resumen = calculadora.calcular(movimientos);

    expect(resumen.cajasDanadas, 5);
    expect(resumen.cajasDisponibles, 95); // 100 - 5, nunca vuelve
  });
}
