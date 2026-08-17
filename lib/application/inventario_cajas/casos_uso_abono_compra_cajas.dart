import 'package:uuid/uuid.dart';
import 'package:agrofield_app/domain/entities/compra_cajas.dart';
import 'package:agrofield_app/domain/repositories/repositorios_transaccionales.dart';
import 'package:agrofield_app/domain/services/calculadora_saldo_compra_cajas.dart';
import 'package:agrofield_app/domain/value_objects/sync_metadata.dart';
import 'package:agrofield_app/domain/value_objects/dinero.dart';
import 'package:agrofield_app/core/session/sesion_actual.dart';

const _uuid = Uuid();

/// Se lanza si el abono excede el saldo pendiente de la compra — evita
/// pagar de más una deuda que ya no existe.
class AbonoExcedeSaldoException implements Exception {
  final double solicitado;
  final double saldoPendiente;
  AbonoExcedeSaldoException(
      {required this.solicitado, required this.saldoPendiente});

  @override
  String toString() =>
      'El abono ($solicitado) excede el saldo pendiente ($saldoPendiente).';
}

class RegistrarAbonoCompraCajas {
  final AbonoCompraCajasRepository _abonoRepo;
  final CompraCajasRepository _compraRepo;
  final SesionActual _sesion;
  final CalculadoraSaldoCompraCajas _calculadora;

  RegistrarAbonoCompraCajas(
    this._abonoRepo,
    this._compraRepo,
    this._sesion, {
    CalculadoraSaldoCompraCajas? calculadora,
  }) : _calculadora = calculadora ?? CalculadoraSaldoCompraCajas();

  Future<void> ejecutar({
    required String compraCajasId,
    required double monto,
    required DateTime fecha,
    String? nota,
  }) async {
    final compra = await _compraRepo.obtenerPorId(compraCajasId);
    if (compra == null) {
      throw ArgumentError('Compra no encontrada: $compraCajasId');
    }
    final abonosExistentes = await _abonoRepo.obtenerPorCompra(compraCajasId);
    final saldo = _calculadora.calcular(compra: compra, abonos: abonosExistentes);

    final montoDinero = Dinero.desdeDecimal(monto);
    if (montoDinero.centavos > saldo.saldoPendiente.centavos) {
      throw AbonoExcedeSaldoException(
        solicitado: monto,
        saldoPendiente: saldo.saldoPendiente.valorDecimal,
      );
    }

    final ahora = DateTime.now();
    final abono = AbonoCompraCajas(
      sync: SyncMetadata(
        id: _uuid.v4(),
        tenantId: _sesion.tenantId,
        creadoEn: ahora,
        actualizadoEn: ahora,
        dispositivoId: _sesion.dispositivoId,
      ),
      compraCajasId: compraCajasId,
      monto: montoDinero,
      fecha: fecha,
      nota: nota,
    );
    await _abonoRepo.registrarAbono(abono);
  }
}

class ConsultarSaldoCompraCajas {
  final CompraCajasRepository _compraRepo;
  final AbonoCompraCajasRepository _abonoRepo;
  final CalculadoraSaldoCompraCajas _calculadora;

  ConsultarSaldoCompraCajas(
    this._compraRepo,
    this._abonoRepo, {
    CalculadoraSaldoCompraCajas? calculadora,
  }) : _calculadora = calculadora ?? CalculadoraSaldoCompraCajas();

  Future<SaldoCompraCajas> ejecutar(String compraCajasId) async {
    final compra = await _compraRepo.obtenerPorId(compraCajasId);
    if (compra == null) {
      throw ArgumentError('Compra no encontrada: $compraCajasId');
    }
    final abonos = await _abonoRepo.obtenerPorCompra(compraCajasId);
    return _calculadora.calcular(compra: compra, abonos: abonos);
  }
}
