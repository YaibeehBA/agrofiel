import 'package:uuid/uuid.dart';
import 'package:agrofield_app/domain/entities/ajuste_cosecha.dart';
import 'package:agrofield_app/domain/entities/movimiento_caja.dart';
import 'package:agrofield_app/domain/repositories/repositorios_transaccionales.dart';
import 'package:agrofield_app/domain/repositories/transaction_runner.dart';
import 'package:agrofield_app/domain/services/calculadora_cosecha_ajustada.dart';
import 'package:agrofield_app/domain/services/calculadora_disponibilidad_lote.dart';
import 'package:agrofield_app/domain/value_objects/sync_metadata.dart';
import 'package:agrofield_app/domain/value_objects/enums.dart';
import 'package:agrofield_app/core/session/sesion_actual.dart';

const _uuid = Uuid();

/// Se lanza cuando un ajuste negativo dejaría la cantidad real por debajo
/// de lo que ya está comprometido (vendido o en merma) para esa
/// clasificación — no se puede "quitar" cajas que ya salieron del lote por
/// otro camino.
class AjusteExcedeCompromisoException implements Exception {
  final String clasificacionId;
  final int cantidadRealNueva;
  final int yaComprometido;
  AjusteExcedeCompromisoException({
    required this.clasificacionId,
    required this.cantidadRealNueva,
    required this.yaComprometido,
  });

  @override
  String toString() =>
      'El ajuste dejaría $cantidadRealNueva cajas, pero ya hay $yaComprometido comprometidas (vendidas o en merma).';
}

/// Se lanza al intentar modificar un lote ya cerrado — decisión confirmada:
/// un lote cerrado se considera finalizado, así que ninguna operación que
/// altere su historial (ajustar cosecha, registrar venta/merma, anular
/// venta/gasto/pago) se permite sobre él. Compartida por
/// `AjustarCosecha`, `RegistrarVenta`, `RegistrarMerma`, `AnularVenta`,
/// `AnularGasto` y `AnularPagoManoObra` — todas comparten la misma
/// invariante ("un lote cerrado no se toca"), solo cambia quién la
/// dispara.
class LoteCerradoException implements Exception {
  @override
  String toString() => 'No se puede realizar esta operación: el lote ya está cerrado.';
}

/// Corrige la cantidad cosechada de una clasificación DESPUÉS de que el
/// lote ya fue registrado — NUNCA edita `LoteClasificacion.cantidadCajas`
/// original. En vez de eso, agrega un `AjusteCosecha` (evento inmutable,
/// ver esa entidad) y un `MovimientoCaja` correspondiente, para que el
/// inventario físico de cajas cuadre con la corrección — misma
/// orquestación de dos aggregate roots dentro de una transacción que ya
/// usan RegistrarCosecha/RegistrarVenta.
class AjustarCosecha {
  final AjusteCosechaRepository _ajusteRepo;
  final LoteRepository _loteRepo;
  final VentaRepository _ventaRepo;
  final MermaRepository _mermaRepo;
  final MovimientoCajaRepository _movimientoCajaRepo;
  final TransactionRunner _transactionRunner;
  final SesionActual _sesion;
  final CalculadoraCosechaAjustada _calculadoraCosecha;
  final CalculadoraDisponibilidadLote _calculadoraDisponibilidad;

  AjustarCosecha(
    this._ajusteRepo,
    this._loteRepo,
    this._ventaRepo,
    this._mermaRepo,
    this._movimientoCajaRepo,
    this._transactionRunner,
    this._sesion, {
    CalculadoraCosechaAjustada? calculadoraCosecha,
    CalculadoraDisponibilidadLote? calculadoraDisponibilidad,
  })  : _calculadoraCosecha = calculadoraCosecha ?? CalculadoraCosechaAjustada(),
        _calculadoraDisponibilidad =
            calculadoraDisponibilidad ?? CalculadoraDisponibilidadLote();

  Future<void> ejecutar({
    required String loteId,
    required String clasificacionId,
    required int diferenciaCajas,
    String? motivo,
    required DateTime fecha,
  }) async {
    if (diferenciaCajas == 0) {
      throw ArgumentError('El ajuste no puede ser cero.');
    }

    final lote = await _loteRepo.obtenerPorId(loteId);
    if (lote == null) {
      throw ArgumentError('Lote no encontrado: $loteId');
    }
    if (lote.estado == EstadoLote.cerrado) {
      throw LoteCerradoException();
    }

    // Si el ajuste es negativo, no puede dejar la cantidad real por debajo
    // de lo ya vendido + merma de esa clasificación — mismo principio que
    // CantidadExcedeDisponibleException (RegistrarVenta/RegistrarMerma),
    // en sentido inverso.
    if (diferenciaCajas < 0) {
      final ventas = await _ventaRepo.obtenerPorLote(loteId);
      final mermas = await _mermaRepo.obtenerPorLote(loteId);
      final ajustesExistentes = await _ajusteRepo.obtenerPorLote(loteId);

      final cosechaAjustada = _calculadoraCosecha.calcular(
        original: lote.clasificaciones,
        ajustes: ajustesExistentes,
      );
      final disponibilidad = _calculadoraDisponibilidad.calcular(
        cosechado: lote.clasificaciones,
        ventas: ventas,
        mermas: mermas,
      );

      final cantidadRealActual =
          cosechaAjustada[clasificacionId]?.cantidadReal ?? 0;
      final yaComprometido = (disponibilidad[clasificacionId]?.vendidas ?? 0) +
          (disponibilidad[clasificacionId]?.merma ?? 0);
      final cantidadRealNueva = cantidadRealActual + diferenciaCajas;

      if (cantidadRealNueva < yaComprometido) {
        throw AjusteExcedeCompromisoException(
          clasificacionId: clasificacionId,
          cantidadRealNueva: cantidadRealNueva,
          yaComprometido: yaComprometido,
        );
      }
    }

    final tenantId = _sesion.tenantId;
    final dispositivoId = _sesion.dispositivoId;
    final ahora = DateTime.now();

    final ajuste = AjusteCosecha(
      sync: SyncMetadata(
        id: _uuid.v4(),
        tenantId: tenantId,
        creadoEn: ahora,
        actualizadoEn: ahora,
        dispositivoId: dispositivoId,
      ),
      loteId: loteId,
      clasificacionId: clasificacionId,
      diferenciaCajas: diferenciaCajas,
      motivo: motivo,
      fecha: fecha,
    );

    final movimiento = MovimientoCaja(
      sync: SyncMetadata(
        id: _uuid.v4(),
        tenantId: tenantId,
        creadoEn: ahora,
        actualizadoEn: ahora,
        dispositivoId: dispositivoId,
      ),
      tipoMovimiento: diferenciaCajas > 0
          ? TipoMovimientoCaja.ajusteCosechaAumento
          : TipoMovimientoCaja.ajusteCosechaDisminucion,
      cantidad: diferenciaCajas.abs(),
      fecha: fecha,
      referenciaTipo: 'lote',
      referenciaId: loteId,
    );

    await _transactionRunner.ejecutarEnTransaccion(() async {
      await _ajusteRepo.registrarAjuste(ajuste);
      await _movimientoCajaRepo.registrarMovimiento(movimiento);
    });
  }
}