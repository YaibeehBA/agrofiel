import 'package:test/test.dart';
import 'package:agrofield_app/domain/services/validador_cierre_lote.dart';
import 'package:agrofield_app/domain/entities/venta.dart';
import 'package:agrofield_app/domain/entities/merma.dart';
import 'package:agrofield_app/domain/value_objects/sync_metadata.dart';
import 'package:agrofield_app/domain/value_objects/cantidad_cajas.dart';
import 'package:agrofield_app/domain/value_objects/dinero.dart';

SyncMetadata _sync(String id) => SyncMetadata(
      id: id,
      tenantId: 'tenant-1',
      creadoEn: DateTime(2026, 1, 1),
      actualizadoEn: DateTime(2026, 1, 1),
    );

void main() {
  final validador = ValidadorCierreLote();

  test('permite cerrar cuando cosechadas = vendidas + merma', () {
    final venta = Venta(
      sync: _sync('v1'),
      loteId: 'lote-1',
      fecha: DateTime(2026, 1, 2),
      detalles: [
        VentaDetalle(
          sync: _sync('vd1'),
          ventaId: 'v1',
          clasificacionId: 'clas-1',
          cantidadCajas: CantidadCajas(30),
          precioUnitario: Dinero.desdeDecimal(5),
          subtotal: Dinero.desdeDecimal(150),
        ),
      ],
    );
    final merma = Merma(
      sync: _sync('m1'),
      loteId: 'lote-1',
      clasificacionId: 'clas-1',
      cantidadCajas: CantidadCajas(10),
      fecha: DateTime(2026, 1, 2),
    );

    final resultado = validador.puedeCerrarse(
      cajasCosechadasTotal: 40,
      ventas: [venta],
      mermas: [merma],
    );

    expect(resultado, isTrue);
  });

  test('no permite cerrar si quedan cajas pendientes', () {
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

    final resultado = validador.puedeCerrarse(
      cajasCosechadasTotal: 40,
      ventas: [venta],
      mermas: const [],
    );

    expect(resultado, isFalse);
    expect(
      validador.cajasPendientes(
        cajasCosechadasTotal: 40,
        ventas: [venta],
        mermas: const [],
      ),
      20,
    );
  });

  test('ventas anuladas no cuentan para el cierre', () {
    final ventaAnulada = Venta(
      sync: _sync('v1'),
      loteId: 'lote-1',
      fecha: DateTime(2026, 1, 2),
      anulada: true,
      detalles: [
        VentaDetalle(
          sync: _sync('vd1'),
          ventaId: 'v1',
          clasificacionId: 'clas-1',
          cantidadCajas: CantidadCajas(40),
          precioUnitario: Dinero.desdeDecimal(5),
          subtotal: Dinero.desdeDecimal(200),
        ),
      ],
    );

    final resultado = validador.puedeCerrarse(
      cajasCosechadasTotal: 40,
      ventas: [ventaAnulada],
      mermas: const [],
    );

    expect(resultado, isFalse);
  });
}
