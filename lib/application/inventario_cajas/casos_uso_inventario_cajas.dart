import 'package:uuid/uuid.dart';
import 'package:agrofield_app/domain/entities/movimiento_caja.dart';
import 'package:agrofield_app/domain/entities/compra_cajas.dart';
import 'package:agrofield_app/domain/repositories/repositorios_transaccionales.dart';
import 'package:agrofield_app/domain/repositories/transaction_runner.dart';
import 'package:agrofield_app/domain/services/calculadora_inventario_cajas.dart';
import 'package:agrofield_app/domain/value_objects/sync_metadata.dart';
import 'package:agrofield_app/domain/value_objects/enums.dart';
import 'package:agrofield_app/domain/value_objects/dinero.dart';
import 'package:agrofield_app/core/session/sesion_actual.dart';

const _uuid = Uuid();

/// Registra la compra Y el movimiento de stock en una sola transacción
/// (mismo patrón que RegistrarCosecha/RegistrarVenta/RegistrarMerma):
/// - `CompraCajas` guarda el lado financiero (tipo, monto total, fecha) —
///   la deuda fiada con el proveedor.
/// - `MovimientoCaja` (entrada_compra) guarda el lado de stock, referenciado
///   a la compra vía `referenciaTipo`/`referenciaId` (trazabilidad).
///
/// Decisión: el precio es libre, no depende de si la caja es
/// nueva o usada — `tipoCaja` es solo informativo.
class RegistrarCompraCajas {
  final CompraCajasRepository _compraRepo;
  final MovimientoCajaRepository _movimientoRepo;
  final TransactionRunner _transactionRunner;
  final SesionActual _sesion;

  RegistrarCompraCajas(
    this._compraRepo,
    this._movimientoRepo,
    this._transactionRunner,
    this._sesion,
  );

  Future<CompraCajas> ejecutar({
    required int cantidadCajas,
    required TipoCajaCompra tipoCaja,
    required double montoTotal,
    required DateTime fecha,
  }) async {
    final ahora = DateTime.now();
    final compraId = _uuid.v4();

    final compra = CompraCajas(
      sync: SyncMetadata(
        id: compraId,
        tenantId: _sesion.tenantId,
        creadoEn: ahora,
        actualizadoEn: ahora,
        dispositivoId: _sesion.dispositivoId,
      ),
      cantidadCajas: cantidadCajas,
      tipoCaja: tipoCaja,
      montoTotal: Dinero.desdeDecimal(montoTotal),
      fecha: fecha,
    );

    final movimiento = MovimientoCaja(
      sync: SyncMetadata(
        id: _uuid.v4(),
        tenantId: _sesion.tenantId,
        creadoEn: ahora,
        actualizadoEn: ahora,
        dispositivoId: _sesion.dispositivoId,
      ),
      tipoMovimiento: TipoMovimientoCaja.entradaCompra,
      cantidad: cantidadCajas,
      fecha: fecha,
      referenciaTipo: 'compra_cajas',
      referenciaId: compraId,
    );

    await _transactionRunner.ejecutarEnTransaccion(() async {
      await _compraRepo.registrarCompra(compra);
      await _movimientoRepo.registrarMovimiento(movimiento);
    });

    return compra;
  }
}

/// Descarte permanente — sin reparación (decisión confirmada).
class RegistrarCajaDanada {
  final MovimientoCajaRepository _repo;
  final SesionActual _sesion;
  RegistrarCajaDanada(this._repo, this._sesion);

  Future<void> ejecutar({required int cantidad, required DateTime fecha}) async {
    final ahora = DateTime.now();
    final movimiento = MovimientoCaja(
      sync: SyncMetadata(
        id: _uuid.v4(),
        tenantId: _sesion.tenantId,
        creadoEn: ahora,
        actualizadoEn: ahora,
        dispositivoId: _sesion.dispositivoId,
      ),
      tipoMovimiento: TipoMovimientoCaja.danada,
      cantidad: cantidad,
      fecha: fecha,
    );
    await _repo.registrarMovimiento(movimiento);
  }
}

class ConsultarInventarioCajas {
  final MovimientoCajaRepository _repo;
  final SesionActual _sesion;
  final CalculadoraInventarioCajas _calculadora;

  ConsultarInventarioCajas(
    this._repo,
    this._sesion, {
    CalculadoraInventarioCajas? calculadora,
  }) : _calculadora = calculadora ?? CalculadoraInventarioCajas();

  Future<ResumenInventarioCajas> ejecutar() async {
    final movimientos = await _repo.obtenerPorTenant(_sesion.tenantId);
    return _calculadora.calcular(movimientos);
  }
}

/// Historial paginado, más reciente primero — usado por `ListaPaginada`
/// (shared/widgets) en vez de traer todo el histórico de una sola vez, que
/// no escala con miles de registros acumulados con el tiempo (ej. ~15
/// compras/mes ya son ~180/año solo de ese tipo de movimiento).
class ConsultarMovimientosCaja {
  final MovimientoCajaRepository _repo;
  final SesionActual _sesion;
  ConsultarMovimientosCaja(this._repo, this._sesion);

  Future<List<MovimientoCaja>> ejecutar({
    required int limite,
    required int desplazamiento,
  }) {
    return _repo.obtenerRecientes(
      _sesion.tenantId,
      limite: limite,
      desplazamiento: desplazamiento,
    );
  }
}

/// Compras fiadas paginadas, más recientes primero.
class ConsultarComprasCajas {
  final CompraCajasRepository _repo;
  final SesionActual _sesion;
  ConsultarComprasCajas(this._repo, this._sesion);

  Future<List<CompraCajas>> ejecutar({
    required int limite,
    required int desplazamiento,
  }) {
    return _repo.obtenerRecientes(
      _sesion.tenantId,
      limite: limite,
      desplazamiento: desplazamiento,
    );
  }
}
