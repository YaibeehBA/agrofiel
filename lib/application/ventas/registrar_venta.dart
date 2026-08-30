import 'package:uuid/uuid.dart';
import 'package:agrofield_app/domain/entities/venta.dart';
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
import 'package:agrofield_app/domain/value_objects/dinero.dart';
import 'package:agrofield_app/core/session/sesion_actual.dart';

const _uuid = Uuid();

/// Detalle de venta capturado por la UI antes de construir el agregado.
class DetalleVentaInput {
  final String clasificacionId;
  final int cantidadCajas;
  final double precioUnitario; // en la unidad decimal (ej. 5.50), no centavos
  const DetalleVentaInput({
    required this.clasificacionId,
    required this.cantidadCajas,
    required this.precioUnitario,
  });
}

/// 1 venta = 1 lote (regla confirmada). Igual que RegistrarCosecha, orquesta
/// dos aggregate roots (Venta y MovimientoCaja) dentro de una única
/// transacción vía TransactionRunner: cuando se vende, las cajas vuelven
/// físicamente al inventario disponible (retorno_venta)
///
/// Antes de construir la venta, valida que ninguna clasificación solicitada
/// exceda lo que realmente queda en el lote — sin esto, nada impedía vender
/// más cajas de las que existían, rompiendo para siempre la invariante de
/// cierre de lote.
///
/// IMPORTANTE: "lo que realmente queda" se calcula sobre la cantidad
/// cosechada REAL (original + ajustes de AjustarCosecha), no sobre
/// `lote.clasificaciones` a secas. `CalculadoraDisponibilidadLote` solo se
/// usa aquí para obtener `vendidas` y `merma` por clasificación (esos
/// valores no dependen de la cosecha original); el disponible final se
/// recalcula a mano contra la cantidad ajustada. Mismo patrón que ya usa
/// `AjustarCosecha` para su propia validación de compromiso.
class RegistrarVenta {
  final VentaRepository _ventaRepo;
  final MovimientoCajaRepository _movimientoCajaRepo;
  final LoteRepository _loteRepo;
  final MermaRepository _mermaRepo;
  final AjusteCosechaRepository _ajusteCosechaRepo;
  final TransactionRunner _transactionRunner;
  final SesionActual _sesion;
  final CalculadoraDisponibilidadLote _calculadoraDisponibilidad;
  final CalculadoraCosechaAjustada _calculadoraCosecha;

  RegistrarVenta(
    this._ventaRepo,
    this._movimientoCajaRepo,
    this._loteRepo,
    this._mermaRepo,
    this._ajusteCosechaRepo,
    this._transactionRunner,
    this._sesion, {
    CalculadoraDisponibilidadLote? calculadoraDisponibilidad,
    CalculadoraCosechaAjustada? calculadoraCosecha,
  })  : _calculadoraDisponibilidad =
            calculadoraDisponibilidad ?? CalculadoraDisponibilidadLote(),
        _calculadoraCosecha = calculadoraCosecha ?? CalculadoraCosechaAjustada();

  Future<Venta> ejecutar({
    required String loteId,
    String? clienteId,
    required DateTime fecha,
    required List<DetalleVentaInput> detalles,
  }) async {
    if (detalles.isEmpty) {
      throw ArgumentError('Una venta debe tener al menos una clasificación.');
    }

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

    // Agrupa por clasificacionId ANTES de comparar contra lo disponible —
    // si la misma venta divide una clasificación en 2+ filas (ej. 5 + 2
    // cajas de "Segunda"), validar cada fila por separado deja pasar
    // combinaciones que juntas superan lo disponible (5+2=7 > 5 disponibles,
    // pero 5≤5 y 2≤5 individualmente sí pasan). Se debe validar la SUMA.
    final solicitadoPorClasificacion = <String, int>{};
    for (final d in detalles) {
      solicitadoPorClasificacion.update(
        d.clasificacionId,
        (actual) => actual + d.cantidadCajas,
        ifAbsent: () => d.cantidadCajas,
      );
    }

    for (final entry in solicitadoPorClasificacion.entries) {
      final vendidas = disponibilidad[entry.key]?.vendidas ?? 0;
      final merma = disponibilidad[entry.key]?.merma ?? 0;
      final cantidadReal = cosechaAjustada[entry.key]?.cantidadReal ??
          (disponibilidad[entry.key]?.cosechadas ?? 0);
      final disponible = cantidadReal - vendidas - merma;

      if (entry.value > disponible) {
        throw CantidadExcedeDisponibleException(
          clasificacionId: entry.key,
          solicitado: entry.value,
          disponible: disponible,
        );
      }
    }

    final tenantId = _sesion.tenantId;
    final dispositivoId = _sesion.dispositivoId;
    final ahora = DateTime.now();
    final ventaId = _uuid.v4();

    final detallesEntidad = detalles.map((d) {
      final precio = Dinero.desdeDecimal(d.precioUnitario);
      final cantidad = CantidadCajas(d.cantidadCajas);
      return VentaDetalle(
        sync: SyncMetadata(
          id: _uuid.v4(),
          tenantId: tenantId,
          creadoEn: ahora,
          actualizadoEn: ahora,
          dispositivoId: dispositivoId,
        ),
        ventaId: ventaId,
        clasificacionId: d.clasificacionId,
        cantidadCajas: cantidad,
        precioUnitario: precio,
        subtotal: precio * d.cantidadCajas,
      );
    }).toList();

    final venta = Venta(
      sync: SyncMetadata(
        id: ventaId,
        tenantId: tenantId,
        creadoEn: ahora,
        actualizadoEn: ahora,
        dispositivoId: dispositivoId,
      ),
      loteId: loteId,
      clienteId: clienteId,
      fecha: fecha,
      detalles: detallesEntidad,
    );

    final totalCajas =
        detalles.fold(0, (acc, d) => acc + d.cantidadCajas);

    final movimiento = MovimientoCaja(
      sync: SyncMetadata(
        id: _uuid.v4(),
        tenantId: tenantId,
        creadoEn: ahora,
        actualizadoEn: ahora,
        dispositivoId: dispositivoId,
      ),
      tipoMovimiento: TipoMovimientoCaja.retornoVenta,
      cantidad: totalCajas,
      fecha: fecha,
      referenciaTipo: 'venta',
      referenciaId: ventaId,
    );

    await _transactionRunner.ejecutarEnTransaccion(() async {
      await _ventaRepo.registrarVenta(venta);
      await _movimientoCajaRepo.registrarMovimiento(movimiento);
    });

    return venta;
  }
}