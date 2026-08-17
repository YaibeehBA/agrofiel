import 'package:test/test.dart';
import 'package:agrofield_app/domain/services/calculadora_rentabilidad_lote.dart';
import 'package:agrofield_app/domain/entities/venta.dart';
import 'package:agrofield_app/domain/entities/gasto.dart';
import 'package:agrofield_app/domain/entities/pago_mano_obra.dart';
import 'package:agrofield_app/domain/entities/merma.dart';
import 'package:agrofield_app/domain/value_objects/sync_metadata.dart';
import 'package:agrofield_app/domain/value_objects/cantidad_cajas.dart';
import 'package:agrofield_app/domain/value_objects/dinero.dart';
import 'package:agrofield_app/domain/value_objects/enums.dart';

SyncMetadata _sync(String id) => SyncMetadata(
      id: id,
      tenantId: 'tenant-1',
      creadoEn: DateTime(2026, 1, 1),
      actualizadoEn: DateTime(2026, 1, 1),
    );

void main() {
  final calculadora = CalculadoraRentabilidadLote();

  test('calcula utilidad positiva correctamente', () {
    final venta = Venta(
      sync: _sync('v1'),
      loteId: 'lote-1',
      fecha: DateTime(2026, 1, 2),
      detalles: [
        VentaDetalle(
          sync: _sync('vd1'),
          ventaId: 'v1',
          clasificacionId: 'clas-1',
          cantidadCajas: CantidadCajas(40),
          precioUnitario: Dinero.desdeDecimal(10),
          subtotal: Dinero.desdeDecimal(400),
        ),
      ],
    );
    final gasto = Gasto(
      sync: _sync('g1'),
      categoriaId: 'cat-1',
      loteId: 'lote-1',
      monto: Dinero.desdeDecimal(100),
      fecha: DateTime(2026, 1, 1),
    );

    final resultado = calculadora.calcular(
      ventas: [venta],
      gastos: [gasto],
      pagos: const [],
      mermas: const [],
      cajasCosechadasTotal: 40,
    );

    expect(resultado.utilidadBruta, 300); // 400 - 100
    expect(resultado.utilidadNeta, 300); // sin mano de obra
    expect(resultado.margenPorcentaje, closeTo(75, 0.01)); // 300/400*100
  });

  test('muestra pérdida real como negativo, sin recortar a 0', () {
    final venta = Venta(
      sync: _sync('v1'),
      loteId: 'lote-1',
      fecha: DateTime(2026, 1, 2),
      detalles: [
        VentaDetalle(
          sync: _sync('vd1'),
          ventaId: 'v1',
          clasificacionId: 'clas-1',
          cantidadCajas: CantidadCajas(20),
          precioUnitario: Dinero.desdeDecimal(5),
          subtotal: Dinero.desdeDecimal(100),
        ),
      ],
    );
    final gasto = Gasto(
      sync: _sync('g1'),
      categoriaId: 'cat-1',
      loteId: 'lote-1',
      monto: Dinero.desdeDecimal(250),
      fecha: DateTime(2026, 1, 1),
    );
    final pago = PagoManoObra(
      sync: _sync('p1'),
      trabajadorId: 't1',
      actividadId: 'a1',
      loteId: 'lote-1',
      modalidad: ModalidadPago.jornalCompleto,
      cantidad: 1,
      valorUnitario: Dinero.desdeDecimal(20),
      montoTotal: Dinero.desdeDecimal(20),
      fecha: DateTime(2026, 1, 1),
    );

    final resultado = calculadora.calcular(
      ventas: [venta],
      gastos: [gasto],
      pagos: [pago],
      mermas: const [],
      cajasCosechadasTotal: 20,
    );

    expect(resultado.utilidadBruta, -150); // 100 - 250
    expect(resultado.utilidadNeta, -170); // -150 - 20
    expect(resultado.margenPorcentaje, closeTo(-170, 0.01)); // -170/100*100
  });

  test('gastos/pagos anulados no cuentan en el cálculo', () {
    final gastoAnulado = Gasto(
      sync: _sync('g1'),
      categoriaId: 'cat-1',
      loteId: 'lote-1',
      monto: Dinero.desdeDecimal(500),
      fecha: DateTime(2026, 1, 1),
      anulado: true,
    );

    final resultado = calculadora.calcular(
      ventas: const [],
      gastos: [gastoAnulado],
      pagos: const [],
      mermas: const [],
      cajasCosechadasTotal: 20,
    );

    expect(resultado.gastosDirectos, Dinero.cero);
    expect(resultado.utilidadBruta, 0);
  });

  test('porcentaje de merma se calcula sobre cajas cosechadas', () {
    final merma = Merma(
      sync: _sync('m1'),
      loteId: 'lote-1',
      clasificacionId: 'clas-1',
      cantidadCajas: CantidadCajas(5),
      fecha: DateTime(2026, 1, 1),
    );

    final resultado = calculadora.calcular(
      ventas: const [],
      gastos: const [],
      pagos: const [],
      mermas: [merma],
      cajasCosechadasTotal: 20,
    );

    expect(resultado.porcentajeMerma, closeTo(25, 0.01)); // 5/20*100
  });
}
