import 'package:drift/drift.dart';
import '../../data/local/database.dart';

/// Tras un envío remoto exitoso, la fila local correspondiente pasa a
/// `sincronizado = true`. Requiere un switch explícito por tabla porque
/// Drift no ofrece una forma genérica de actualizar una tabla arbitraria
/// por nombre en tiempo de ejecución sin perder el tipado — 19 tablas
/// tienen columnas de sync, así que están todas aquí.
Future<void> marcarFilaComoSincronizada(
  AppDatabase db,
  String tabla,
  String registroId,
) async {
  final companion = const _SincronizadoCompanion();

  switch (tabla) {
    case 'sectores':
      await (db.update(db.sectores)..where((t) => t.id.equals(registroId)))
          .write(SectoresCompanion(sincronizado: companion.valor));
      break;
    case 'cultivos':
      await (db.update(db.cultivos)..where((t) => t.id.equals(registroId)))
          .write(CultivosCompanion(sincronizado: companion.valor));
      break;
    case 'clasificaciones':
      await (db.update(db.clasificaciones)
            ..where((t) => t.id.equals(registroId)))
          .write(ClasificacionesCompanion(sincronizado: companion.valor));
      break;
    case 'trabajadores':
      await (db.update(db.trabajadores)
            ..where((t) => t.id.equals(registroId)))
          .write(TrabajadoresCompanion(sincronizado: companion.valor));
      break;
    case 'actividades':
      await (db.update(db.actividades)
            ..where((t) => t.id.equals(registroId)))
          .write(ActividadesCompanion(sincronizado: companion.valor));
      break;
    case 'categorias_gasto':
      await (db.update(db.categoriasGasto)
            ..where((t) => t.id.equals(registroId)))
          .write(CategoriasGastoCompanion(sincronizado: companion.valor));
      break;
    case 'clientes':
      await (db.update(db.clientes)..where((t) => t.id.equals(registroId)))
          .write(ClientesCompanion(sincronizado: companion.valor));
      break;
    case 'lotes':
      await (db.update(db.lotes)..where((t) => t.id.equals(registroId)))
          .write(LotesCompanion(sincronizado: companion.valor));
      break;
    case 'lote_clasificaciones':
      await (db.update(db.loteClasificaciones)
            ..where((t) => t.id.equals(registroId)))
          .write(LoteClasificacionesCompanion(sincronizado: companion.valor));
      break;
    case 'ajustes_cosecha':
      await (db.update(db.ajustesCosecha)
            ..where((t) => t.id.equals(registroId)))
          .write(AjustesCosechaCompanion(sincronizado: companion.valor));
      break;
    case 'ventas':
      await (db.update(db.ventas)..where((t) => t.id.equals(registroId)))
          .write(VentasCompanion(sincronizado: companion.valor));
      break;
    case 'anulaciones_venta':
      await (db.update(db.anulacionesVenta)
            ..where((t) => t.id.equals(registroId)))
          .write(AnulacionesVentaCompanion(sincronizado: companion.valor));
      break;
    case 'venta_detalles':
      await (db.update(db.ventaDetalles)
            ..where((t) => t.id.equals(registroId)))
          .write(VentaDetallesCompanion(sincronizado: companion.valor));
      break;
    case 'mermas':
      await (db.update(db.mermas)..where((t) => t.id.equals(registroId)))
          .write(MermasCompanion(sincronizado: companion.valor));
      break;
    case 'movimientos_caja':
      await (db.update(db.movimientosCaja)
            ..where((t) => t.id.equals(registroId)))
          .write(MovimientosCajaCompanion(sincronizado: companion.valor));
      break;
    case 'compras_cajas':
      await (db.update(db.comprasCajas)..where((t) => t.id.equals(registroId)))
          .write(ComprasCajasCompanion(sincronizado: companion.valor));
      break;
    case 'abonos_compra_cajas':
      await (db.update(db.abonosCompraCajas)
            ..where((t) => t.id.equals(registroId)))
          .write(AbonosCompraCajasCompanion(sincronizado: companion.valor));
      break;
    case 'gastos':
      await (db.update(db.gastos)..where((t) => t.id.equals(registroId)))
          .write(GastosCompanion(sincronizado: companion.valor));
      break;
    case 'anulaciones_gasto':
      await (db.update(db.anulacionesGasto)
            ..where((t) => t.id.equals(registroId)))
          .write(AnulacionesGastoCompanion(sincronizado: companion.valor));
      break;
    case 'pagos_mano_obra':
      await (db.update(db.pagosManoObra)
            ..where((t) => t.id.equals(registroId)))
          .write(PagosManoObraCompanion(sincronizado: companion.valor));
      break;
    case 'anulaciones_pago_mano_obra':
      await (db.update(db.anulacionesPagoManoObra)
            ..where((t) => t.id.equals(registroId)))
          .write(
              AnulacionesPagoManoObraCompanion(sincronizado: companion.valor));
      break;
    default:
      throw ArgumentError('Tabla desconocida para marcar sincronizada: $tabla');
  }
}

class _SincronizadoCompanion {
  const _SincronizadoCompanion();
  Value<bool> get valor => const Value(true);
}