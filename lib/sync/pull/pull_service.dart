import 'package:drift/drift.dart';

import '../../data/local/database.dart';
import '../../data/remote/supabase_remote_writer.dart';
import '../../data/local/mappers/catalogos_mapper.dart';
import '../../data/local/mappers/lote_mapper.dart';
import '../../data/local/mappers/venta_mapper.dart';
import '../../data/local/mappers/merma_mapper.dart';
import '../../data/local/mappers/movimiento_caja_mapper.dart';
import '../../data/local/mappers/gasto_mapper.dart';
import '../../data/local/mappers/pago_mano_obra_mapper.dart';
import '../../data/local/mappers/compra_cajas_mapper.dart';
import '../../core/session/sesion_actual.dart';

/// Trae cambios remotos y los aplica localmente — el complemento de
/// `SyncEngine` (que solo empuja local → remoto). Diseño clave:
///
/// 1. **Incremental por tabla**: cada tabla guarda su propio cursor en
///    `SyncCursors` (`actualizado_en` de la fila más reciente ya traída).
///    La primera vez que se llama (sin cursor previo) trae la tabla
///    completa — esto es lo que reconstruye el estado local al iniciar
///    sesión en un dispositivo nuevo.
/// 2. **Nunca pisa un cambio local pendiente**: antes de aplicar una fila
///    remota, se verifica si existe una entrada en `outbox_sync` para ese
///    mismo `tabla`+`registroId` — si existe, significa que hay una
///    escritura local todavía no confirmada al servidor, y se salta esa
///    fila en este ciclo (se aplicará en un pull futuro, después de que el
///    push local se confirme y limpie el outbox).
/// 3. **`sincronizado` se fuerza a `true`** en todo lo que entra por pull
///    (ver `xDesdeRemoto()` en cada mapper) — por definición, si vino del
///    servidor ya está sincronizado.
class PullService {
  final AppDatabase _db;
  final SupabaseRemoteWriter _remoteWriter;
  final SesionActual _sesion;

  PullService(this._db, this._remoteWriter, this._sesion);

  /// Orden deliberado: catálogos primero (de los que todo lo demás
  /// depende vía FK), luego lotes, luego lo que depende de lotes. Si se
  /// aplicara una venta antes que su lote, el INSERT local fallaría por
  /// FK — Drift no difiere restricciones de FK como Postgres.
  static const _tablasEnOrden = [
    'sectores',
    'cultivos',
    'clasificaciones',
    'trabajadores',
    'actividades',
    'categorias_gasto',
    'clientes',
    'lotes',
    'lote_clasificaciones',
    'ventas',
    'venta_detalles',
    'anulaciones_venta',
    'mermas',
    'movimientos_caja',
    'compras_cajas',
    'abonos_compra_cajas',
    'gastos',
    'anulaciones_gasto',
    'pagos_mano_obra',
    'anulaciones_pago_mano_obra',
  ];

  Future<void> sincronizarTodo() async {
    for (final tabla in _tablasEnOrden) {
      await _pullTabla(tabla);
    }
  }

  Future<void> _pullTabla(String tabla) async {
    final cursor = await _obtenerCursor(tabla);
    final filas = await _remoteWriter.obtenerFilasDesde(
      tabla: tabla,
      tenantId: _sesion.tenantId,
      desde: cursor,
    );
    if (filas.isEmpty) return;

    var maxActualizado = cursor ?? DateTime.fromMillisecondsSinceEpoch(0);

    for (final fila in filas) {
      final registroId = fila['id'] as String;
      final tienePendiente = await _tienePendienteEnOutbox(tabla, registroId);
      if (tienePendiente) continue;

      await _upsertLocal(tabla, fila);

      final actualizado = DateTime.parse(fila['actualizado_en'] as String);
      if (actualizado.isAfter(maxActualizado)) {
        maxActualizado = actualizado;
      }
    }

    await _guardarCursor(tabla, maxActualizado);
  }

  Future<bool> _tienePendienteEnOutbox(String tabla, String registroId) async {
    final fila = await (_db.select(_db.outboxSync)
          ..where((t) =>
              t.tabla.equals(tabla) & t.registroId.equals(registroId))
          ..limit(1))
        .getSingleOrNull();
    return fila != null;
  }

  Future<void> _upsertLocal(String tabla, Map<String, dynamic> j) async {
    switch (tabla) {
      case 'sectores':
        await _db.into(_db.sectores).insertOnConflictUpdate(sectorDesdeRemoto(j));
        break;
      case 'cultivos':
        await _db.into(_db.cultivos).insertOnConflictUpdate(cultivoDesdeRemoto(j));
        break;
      case 'clasificaciones':
        await _db
            .into(_db.clasificaciones)
            .insertOnConflictUpdate(clasificacionDesdeRemoto(j));
        break;
      case 'trabajadores':
        await _db
            .into(_db.trabajadores)
            .insertOnConflictUpdate(trabajadorDesdeRemoto(j));
        break;
      case 'actividades':
        await _db
            .into(_db.actividades)
            .insertOnConflictUpdate(actividadDesdeRemoto(j));
        break;
      case 'categorias_gasto':
        await _db
            .into(_db.categoriasGasto)
            .insertOnConflictUpdate(categoriaGastoDesdeRemoto(j));
        break;
      case 'clientes':
        await _db.into(_db.clientes).insertOnConflictUpdate(clienteDesdeRemoto(j));
        break;
      case 'lotes':
        await _db.into(_db.lotes).insertOnConflictUpdate(loteDesdeRemoto(j));
        break;
      case 'lote_clasificaciones':
        await _db
            .into(_db.loteClasificaciones)
            .insertOnConflictUpdate(loteClasificacionDesdeRemoto(j));
        break;
      case 'ventas':
        await _db.into(_db.ventas).insertOnConflictUpdate(ventaDesdeRemoto(j));
        break;
      case 'venta_detalles':
        await _db
            .into(_db.ventaDetalles)
            .insertOnConflictUpdate(ventaDetalleDesdeRemoto(j));
        break;
      case 'anulaciones_venta':
        await _db
            .into(_db.anulacionesVenta)
            .insertOnConflictUpdate(anulacionVentaDesdeRemoto(j));
        break;
      case 'mermas':
        await _db.into(_db.mermas).insertOnConflictUpdate(mermaDesdeRemoto(j));
        break;
      case 'movimientos_caja':
        await _db
            .into(_db.movimientosCaja)
            .insertOnConflictUpdate(movimientoCajaDesdeRemoto(j));
        break;
      case 'compras_cajas':
        await _db
            .into(_db.comprasCajas)
            .insertOnConflictUpdate(compraCajasDesdeRemoto(j));
        break;
      case 'abonos_compra_cajas':
        await _db
            .into(_db.abonosCompraCajas)
            .insertOnConflictUpdate(abonoCompraCajasDesdeRemoto(j));
        break;
      case 'gastos':
        await _db.into(_db.gastos).insertOnConflictUpdate(gastoDesdeRemoto(j));
        break;
      case 'anulaciones_gasto':
        await _db
            .into(_db.anulacionesGasto)
            .insertOnConflictUpdate(anulacionGastoDesdeRemoto(j));
        break;
      case 'pagos_mano_obra':
        await _db
            .into(_db.pagosManoObra)
            .insertOnConflictUpdate(pagoManoObraDesdeRemoto(j));
        break;
      case 'anulaciones_pago_mano_obra':
        await _db
            .into(_db.anulacionesPagoManoObra)
            .insertOnConflictUpdate(anulacionPagoManoObraDesdeRemoto(j));
        break;
      default:
        throw ArgumentError('Tabla desconocida en pull: $tabla');
    }
  }

  Future<DateTime?> _obtenerCursor(String tabla) async {
    final fila = await (_db.select(_db.syncCursors)
          ..where((t) => t.tabla.equals(tabla)))
        .getSingleOrNull();
    return fila?.ultimaSincronizacion;
  }

  Future<void> _guardarCursor(String tabla, DateTime valor) async {
    await _db.into(_db.syncCursors).insertOnConflictUpdate(
          SyncCursorsCompanion.insert(
            tabla: tabla,
            ultimaSincronizacion: valor,
          ),
        );
  }
}
