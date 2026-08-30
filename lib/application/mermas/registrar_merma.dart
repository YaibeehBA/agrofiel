import 'package:uuid/uuid.dart';
import 'package:agrofield_app/domain/entities/merma.dart';
import 'package:agrofield_app/domain/entities/movimiento_caja.dart';
import 'package:agrofield_app/domain/repositories/repositorios_transaccionales.dart';
import 'package:agrofield_app/domain/repositories/transaction_runner.dart';
import 'package:agrofield_app/domain/services/calculadora_cosecha_ajustada.dart';
import 'package:agrofield_app/domain/services/calculadora_disponibilidad_lote.dart';
import 'package:agrofield_app/application/lotes/ajustar_cosecha.dart'
    show LoteCerradoException;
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
/// Antes de construir la merma, valida que la cantidad no exceda lo que
/// realmente queda disponible en esa clasificación del lote — mismo motivo
/// que en RegistrarVenta: sin esto, nada impedía registrar más merma de la
/// que existía físicamente, rompiendo la invariante
/// `cosechadas = vendidas + merma` del cierre de lote.
///
/// IMPORTANTE: "lo que realmente queda" se calcula sobre la cantidad
/// cosechada REAL (original + ajustes de AjustarCosecha), no sobre
/// `lote.clasificaciones` a secas. `CalculadoraDisponibilidadLote` solo se
/// usa aquí para obtener `vendidas` y `merma` por clasificación (esos
/// valores no dependen de la cosecha original); el disponible final se
/// recalcula a mano contra la cantidad ajustada. Mismo patrón que ya usa
/// `AjustarCosecha` para su propia validación de compromiso.
class RegistrarMerma {
  final MermaRepository _mermaRepo;
  final MovimientoCajaRepository _movimientoCajaRepo;
  final LoteRepository _loteRepo;
  final VentaRepository _ventaRepo;
  final AjusteCosechaRepository _ajusteCosechaRepo;
  final TransactionRunner _transactionRunner;
  final SesionActual _sesion;
  final CalculadoraDisponibilidadLote _calculadoraDisponibilidad;
  final CalculadoraCosechaAjustada _calculadoraCosecha;

  RegistrarMerma(
    this._mermaRepo,
    this._movimientoCajaRepo,
    this._loteRepo,
    this._ventaRepo,
    this._ajusteCosechaRepo,
    this._transactionRunner,
    this._sesion, {
    CalculadoraDisponibilidadLote? calculadoraDisponibilidad,
    CalculadoraCosechaAjustada? calculadoraCosecha,
  })  : _calculadoraDisponibilidad =
            calculadoraDisponibilidad ?? CalculadoraDisponibilidadLote(),
        _calculadoraCosecha = calculadoraCosecha ?? CalculadoraCosechaAjustada();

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
    if (lote.estado == EstadoLote.cerrado) {
      throw LoteCerradoException();
    }

    final ventasExistentes = await _ventaRepo.obtenerPorLote(loteId);
    final mermasExistentes = await _mermaRepo.obtenerPorLote(loteId);
    final ajustesExistentes = await _ajusteCosechaRepo.obtenerPorLote(loteId);

    // vendidas/merma por clasificación (correctos independientemente del
    // ajuste, ya que solo agrupan ventas y mermas existentes).
    final disponibilidad = _calculadoraDisponibilidad.calcular(
      cosechado: lote.clasificaciones,
      ventas: ventasExistentes,
      mermas: mermasExistentes,
    );

    // Cantidad real cosechada (original + ajustes).
    final cosechaAjustada = _calculadoraCosecha.calcular(
      original: lote.clasificaciones,
      ajustes: ajustesExistentes,
    );

    final vendidas = disponibilidad[clasificacionId]?.vendidas ?? 0;
    final merma = disponibilidad[clasificacionId]?.merma ?? 0;
    final cantidadReal = cosechaAjustada[clasificacionId]?.cantidadReal ??
        (disponibilidad[clasificacionId]?.cosechadas ?? 0);
    final disponible = cantidadReal - vendidas - merma;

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

    final nuevaMerma = Merma(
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
      referenciaId: nuevaMerma.sync.id,
    );

    await _transactionRunner.ejecutarEnTransaccion(() async {
      await _mermaRepo.registrarMerma(nuevaMerma);
      await _movimientoCajaRepo.registrarMovimiento(movimiento);
    });

    return nuevaMerma;
  }
}