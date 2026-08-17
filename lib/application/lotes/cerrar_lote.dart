import 'package:agrofield_app/domain/repositories/repositorios_transaccionales.dart';
import 'package:agrofield_app/domain/services/validador_cierre_lote.dart';
import 'package:agrofield_app/domain/value_objects/enums.dart';

/// Se lanza cuando el lote no cumple la invariante de cierre. La UI debe
/// capturar esta excepción y mostrar cuántas cajas faltan (usa
/// `ValidadorCierreLote.cajasPendientes` para ese mensaje).
class LoteNoPuedeCerrarseException implements Exception {
  final int cajasPendientes;
  LoteNoPuedeCerrarseException(this.cajasPendientes);

  @override
  String toString() =>
      'El lote no puede cerrarse: quedan $cajasPendientes cajas sin vender ni registrar como merma.';
}

class CerrarLote {
  final LoteRepository _loteRepo;
  final VentaRepository _ventaRepo;
  final MermaRepository _mermaRepo;
  final ValidadorCierreLote _validador;

  CerrarLote(
    this._loteRepo,
    this._ventaRepo,
    this._mermaRepo, {
    ValidadorCierreLote? validador,
  }) : _validador = validador ?? ValidadorCierreLote();

  Future<void> ejecutar(String loteId) async {
    final lote = await _loteRepo.obtenerPorId(loteId);
    if (lote == null) {
      throw ArgumentError('Lote no encontrado: $loteId');
    }

    final ventas = await _ventaRepo.obtenerPorLote(loteId);
    final mermas = await _mermaRepo.obtenerPorLote(loteId);

    final puedeCerrarse = _validador.puedeCerrarse(
      cajasCosechadasTotal: lote.cajasCosechadasTotal.valor,
      ventas: ventas,
      mermas: mermas,
    );

    if (!puedeCerrarse) {
      final pendientes = _validador.cajasPendientes(
        cajasCosechadasTotal: lote.cajasCosechadasTotal.valor,
        ventas: ventas,
        mermas: mermas,
      );
      throw LoteNoPuedeCerrarseException(pendientes);
    }

    final loteCerrado = lote.copyWith(
      estado: EstadoLote.cerrado,
      sync: lote.sync.marcarComoModificado(ahora: DateTime.now()),
    );

    await _loteRepo.actualizarEstado(loteId, loteCerrado);
  }
}