import 'package:uuid/uuid.dart';
import 'package:agrofield_app/domain/entities/merma.dart';
import 'package:agrofield_app/domain/entities/movimiento_caja.dart';
import 'package:agrofield_app/domain/repositories/repositorios_transaccionales.dart';
import 'package:agrofield_app/domain/repositories/transaction_runner.dart';
import 'package:agrofield_app/domain/services/calculadora_disponibilidad_lote.dart';
import 'package:agrofield_app/domain/value_objects/sync_metadata.dart';
import 'package:agrofield_app/domain/value_objects/enums.dart';
import 'package:agrofield_app/domain/value_objects/cantidad_cajas.dart';
import 'package:agrofield_app/core/session/sesion_actual.dart';

const _uuid = Uuid();

/// Cuando se pierde producto, la caja física vuelve al inventario vacía
/// (regla de negocio explícita: "la caja nunca se desecha"). Por eso este
/// caso de uso también orquesta un MovimientoCaja `retorno_merma`, igual
/// patrón que RegistrarCosecha/RegistrarVenta.
///
/// Antes de construir la merma, valida contra `CalculadoraDisponibilidadLote`
/// que la cantidad no exceda lo que realmente queda disponible en esa
/// clasificación del lote — mismo motivo que en RegistrarVenta: sin esto,
/// nada impedía registrar más merma de la que existía físicamente,
/// rompiendo la invariante `cosechadas = vendidas + merma` del cierre de
/// lote.
class RegistrarMerma {
  final MermaRepository _mermaRepo;
  final MovimientoCajaRepository _movimientoCajaRepo;
  final LoteRepository _loteRepo;
  final VentaRepository _ventaRepo;
  final TransactionRunner _transactionRunner;
  final SesionActual _sesion;
  final CalculadoraDisponibilidadLote _calculadoraDisponibilidad;

  RegistrarMerma(
    this._mermaRepo,
    this._movimientoCajaRepo,
    this._loteRepo,
    this._ventaRepo,
    this._transactionRunner,
    this._sesion, {
    CalculadoraDisponibilidadLote? calculadoraDisponibilidad,
  }) : _calculadoraDisponibilidad =
            calculadoraDisponibilidad ?? CalculadoraDisponibilidadLote();

  Future<Merma> ejecutar({
    required String loteId,
    required String clasificacionId,
    required int cantidadCajas,
    String? motivo,
    required DateTime fecha,
  }) async {
    final lote = await _loteRepo.obtenerPorId(loteId);
    if (lote == null) {
      throw ArgumentError('Lote no encontrado: $loteId');
    }

    final ventasExistentes = await _ventaRepo.obtenerPorLote(loteId);
    final mermasExistentes = await _mermaRepo.obtenerPorLote(loteId);

    final disponibilidad = _calculadoraDisponibilidad.calcular(
      cosechado: lote.clasificaciones,
      ventas: ventasExistentes,
      mermas: mermasExistentes,
    );

    final disponible = disponibilidad[clasificacionId]?.disponibles ?? 0;
    if (cantidadCajas > disponible) {
      throw CantidadExcedeDisponibleException(
        clasificacionId: clasificacionId,
        solicitado: cantidadCajas,
        disponible: disponible,
      );
    }

    final tenantId = _sesion.tenantId;
    final dispositivoId = _sesion.dispositivoId;
    final ahora = DateTime.now();

    final merma = Merma(
      sync: SyncMetadata(
        id: _uuid.v4(),
        tenantId: tenantId,
        creadoEn: ahora,
        actualizadoEn: ahora,
        dispositivoId: dispositivoId,
      ),
      loteId: loteId,
      clasificacionId: clasificacionId,
      cantidadCajas: CantidadCajas(cantidadCajas),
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
      tipoMovimiento: TipoMovimientoCaja.retornoMerma,
      cantidad: cantidadCajas,
      fecha: fecha,
      referenciaTipo: 'merma',
      referenciaId: merma.sync.id,
    );

    await _transactionRunner.ejecutarEnTransaccion(() async {
      await _mermaRepo.registrarMerma(merma);
      await _movimientoCajaRepo.registrarMovimiento(movimiento);
    });

    return merma;
  }
}