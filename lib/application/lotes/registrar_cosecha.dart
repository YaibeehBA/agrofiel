import 'package:uuid/uuid.dart';
import 'package:agrofield_app/domain/entities/lote.dart';
import 'package:agrofield_app/domain/entities/movimiento_caja.dart';
import 'package:agrofield_app/domain/repositories/repositorios_transaccionales.dart';
import 'package:agrofield_app/domain/repositories/transaction_runner.dart';
import 'package:agrofield_app/domain/value_objects/sync_metadata.dart';
import 'package:agrofield_app/domain/value_objects/enums.dart';
import 'package:agrofield_app/domain/value_objects/cantidad_cajas.dart';
import 'package:agrofield_app/core/session/sesion_actual.dart';

const _uuid = Uuid();

/// Detalle de una clasificación cosechada, tal como lo captura la UI antes
/// de construir el agregado Lote.
class DetalleCosecha {
  final String clasificacionId;
  final int cantidadCajas;
  const DetalleCosecha(
      {required this.clasificacionId, required this.cantidadCajas});
}

/// Primer caso de uso que orquesta DOS aggregate roots distintos (Lote y
/// MovimientoCaja). La orquestación vive aquí, en `application`, y NO en
/// ninguno de los dos repositorios — así se respeta el límite de cada
/// agregado (ver nota en lote_repository_impl.dart).
///
/// Ambas escrituras ocurren dentro de una sola transacción atómica vía
/// `TransactionRunner` — si el MovimientoCaja falla, el Lote recién creado
/// (y sus LoteClasificacion) también se revierten. `tenantId`/`dispositivoId`
/// se toman de `SesionActual`, no se piden al llamador.
class RegistrarCosecha {
  final LoteRepository _loteRepo;
  final MovimientoCajaRepository _movimientoCajaRepo;
  final TransactionRunner _transactionRunner;
  final SesionActual _sesion;

  RegistrarCosecha(
    this._loteRepo,
    this._movimientoCajaRepo,
    this._transactionRunner,
    this._sesion,
  );

  Future<Lote> ejecutar({
    required String cultivoId,
    required String sectorId,
    required DateTime fechaCosecha,
    required List<DetalleCosecha> detalles,
  }) async {
    if (detalles.isEmpty) {
      throw ArgumentError(
          'Una cosecha debe tener al menos una clasificación con cajas.');
    }

    final tenantId = _sesion.tenantId;
    final dispositivoId = _sesion.dispositivoId;
    final ahora = DateTime.now();
    final loteId = _uuid.v4();

    final clasificaciones = detalles
        .map((d) => LoteClasificacion(
              sync: SyncMetadata(
                id: _uuid.v4(),
                tenantId: tenantId,
                creadoEn: ahora,
                actualizadoEn: ahora,
                dispositivoId: dispositivoId,
              ),
              loteId: loteId,
              clasificacionId: d.clasificacionId,
              cantidadCajas: CantidadCajas(d.cantidadCajas),
            ))
        .toList();

    final totalCajas = detalles.fold(0, (acc, d) => acc + d.cantidadCajas);

    final lote = Lote(
      sync: SyncMetadata(
        id: loteId,
        tenantId: tenantId,
        creadoEn: ahora,
        actualizadoEn: ahora,
        dispositivoId: dispositivoId,
      ),
      cultivoId: cultivoId,
      sectorId: sectorId,
      fechaCosecha: fechaCosecha,
      estado: EstadoLote.abierto,
      cajasCosechadasTotal: CantidadCajas(totalCajas),
      clasificaciones: clasificaciones,
    );

    final movimiento = MovimientoCaja(
      sync: SyncMetadata(
        id: _uuid.v4(),
        tenantId: tenantId,
        creadoEn: ahora,
        actualizadoEn: ahora,
        dispositivoId: dispositivoId,
      ),
      tipoMovimiento: TipoMovimientoCaja.salidaCosecha,
      cantidad: totalCajas,
      fecha: fechaCosecha,
      referenciaTipo: 'lote',
      referenciaId: loteId,
    );

    await _transactionRunner.ejecutarEnTransaccion(() async {
      await _loteRepo.registrarCosecha(lote);
      await _movimientoCajaRepo.registrarMovimiento(movimiento);
    });

    return lote;
  }
}
