import 'package:drift/drift.dart';
import 'package:agrofield_app/domain/entities/venta.dart';
import 'package:agrofield_app/domain/value_objects/cantidad_cajas.dart';
import 'package:agrofield_app/domain/value_objects/dinero.dart';
import 'package:agrofield_app/domain/value_objects/sync_metadata.dart';

import '../database.dart';

SyncMetadata _sync({
  required String id,
  required String tenantId,
  required DateTime creadoEn,
  required DateTime actualizadoEn,
  required bool eliminado,
  required int version,
  required bool sincronizado,
  required String? dispositivoId,
}) =>
    SyncMetadata(
      id: id,
      tenantId: tenantId,
      creadoEn: creadoEn,
      actualizadoEn: actualizadoEn,
      eliminado: eliminado,
      version: version,
      sincronizado: sincronizado,
      dispositivoId: dispositivoId,
    );

Map<String, dynamic> _syncToJson(SyncMetadata s) => {
      'id': s.id,
      'tenant_id': s.tenantId,
      'creado_en': s.creadoEn.toIso8601String(),
      'actualizado_en': s.actualizadoEn.toIso8601String(),
      'eliminado': s.eliminado,
      'version': s.version,
      'sincronizado': s.sincronizado,
      'dispositivo_id': s.dispositivoId,
    };

Venta ventaDesdeFila(
  VentaRow fila, {
  List<VentaDetalle> detalles = const [],
  bool anulada = false,
}) =>
    Venta(
      sync: _sync(
        id: fila.id,
        tenantId: fila.tenantId,
        creadoEn: fila.creadoEn,
        actualizadoEn: fila.actualizadoEn,
        eliminado: fila.eliminado,
        version: fila.version,
        sincronizado: fila.sincronizado,
        dispositivoId: fila.dispositivoId,
      ),
      loteId: fila.loteId,
      clienteId: fila.clienteId,
      fecha: fila.fecha,
      anulada: anulada,
      detalles: detalles,
    );

VentasCompanion ventaACompanion(Venta v) => VentasCompanion.insert(
      id: v.sync.id,
      tenantId: v.sync.tenantId,
      loteId: v.loteId,
      clienteId: Value(v.clienteId),
      fecha: v.fecha,
      creadoEn: Value(v.sync.creadoEn),
      actualizadoEn: Value(v.sync.actualizadoEn),
      eliminado: Value(v.sync.eliminado),
      version: Value(v.sync.version),
      sincronizado: Value(v.sync.sincronizado),
      dispositivoId: Value(v.sync.dispositivoId),
    );

Map<String, dynamic> ventaToJson(Venta v) => {
      ..._syncToJson(v.sync),
      'lote_id': v.loteId,
      'cliente_id': v.clienteId,
      'fecha': v.fecha.toIso8601String(),
    };

AnulacionVenta anulacionVentaDesdeFila(AnulacionVentaRow fila) =>
    AnulacionVenta(
      sync: _sync(
        id: fila.id,
        tenantId: fila.tenantId,
        creadoEn: fila.creadoEn,
        actualizadoEn: fila.actualizadoEn,
        eliminado: fila.eliminado,
        version: fila.version,
        sincronizado: fila.sincronizado,
        dispositivoId: fila.dispositivoId,
      ),
      ventaId: fila.ventaId,
      motivo: fila.motivo,
      fecha: fila.fecha,
    );

AnulacionesVentaCompanion anulacionVentaACompanion(AnulacionVenta a) =>
    AnulacionesVentaCompanion.insert(
      id: a.sync.id,
      tenantId: a.sync.tenantId,
      ventaId: a.ventaId,
      motivo: Value(a.motivo),
      fecha: a.fecha,
      creadoEn: Value(a.sync.creadoEn),
      actualizadoEn: Value(a.sync.actualizadoEn),
      eliminado: Value(a.sync.eliminado),
      version: Value(a.sync.version),
      sincronizado: Value(a.sync.sincronizado),
      dispositivoId: Value(a.sync.dispositivoId),
    );

Map<String, dynamic> anulacionVentaToJson(AnulacionVenta a) => {
      ..._syncToJson(a.sync),
      'venta_id': a.ventaId,
      'motivo': a.motivo,
      'fecha': a.fecha.toIso8601String(),
    };

VentaDetalle ventaDetalleDesdeFila(VentaDetalleRow fila) => VentaDetalle(
      sync: _sync(
        id: fila.id,
        tenantId: fila.tenantId,
        creadoEn: fila.creadoEn,
        actualizadoEn: fila.actualizadoEn,
        eliminado: fila.eliminado,
        version: fila.version,
        sincronizado: fila.sincronizado,
        dispositivoId: fila.dispositivoId,
      ),
      ventaId: fila.ventaId,
      clasificacionId: fila.clasificacionId,
      cantidadCajas: CantidadCajas(fila.cantidadCajas),
      precioUnitario: Dinero.desdeCentavos(fila.precioUnitarioCentavos),
      subtotal: Dinero.desdeCentavos(fila.subtotalCentavos),
    );

VentaDetallesCompanion ventaDetalleACompanion(VentaDetalle vd) =>
    VentaDetallesCompanion.insert(
      id: vd.sync.id,
      tenantId: vd.sync.tenantId,
      ventaId: vd.ventaId,
      clasificacionId: vd.clasificacionId,
      cantidadCajas: vd.cantidadCajas.valor,
      precioUnitarioCentavos: vd.precioUnitario.centavos,
      subtotalCentavos: vd.subtotal.centavos,
      creadoEn: Value(vd.sync.creadoEn),
      actualizadoEn: Value(vd.sync.actualizadoEn),
      eliminado: Value(vd.sync.eliminado),
      version: Value(vd.sync.version),
      sincronizado: Value(vd.sync.sincronizado),
      dispositivoId: Value(vd.sync.dispositivoId),
    );

Map<String, dynamic> ventaDetalleToJson(VentaDetalle vd) => {
      ..._syncToJson(vd.sync),
      'venta_id': vd.ventaId,
      'clasificacion_id': vd.clasificacionId,
      'cantidad_cajas': vd.cantidadCajas.valor,
      // La tabla venta_detalles en Postgres guarda estos dos campos como
      // NUMERIC decimal (precio_unitario, subtotal) — NO como centavos
      // entero, a diferencia de casi todo el resto del esquema (esa
      // inconsistencia de convención quedó documentada, no se resuelve
      // aquí). El VO Dinero sigue guardando centavos internamente (y así
      // se persiste en Drift local, sin cambios); esta conversión SOLO
      // ocurre en la frontera hacia Supabase.
      'precio_unitario': vd.precioUnitario.centavos / 100,
      'subtotal': vd.subtotal.centavos / 100,
    };

// ===================================================================
// PULL: JSON remoto -> Companion local (ver nota en catalogos_mapper.dart)
// ===================================================================

VentasCompanion ventaDesdeRemoto(Map<String, dynamic> j) => VentasCompanion.insert(
      id: j['id'] as String,
      tenantId: j['tenant_id'] as String,
      loteId: j['lote_id'] as String,
      clienteId: Value(j['cliente_id'] as String?),
      fecha: DateTime.parse(j['fecha'] as String),
      creadoEn: Value(DateTime.parse(j['creado_en'] as String)),
      actualizadoEn: Value(DateTime.parse(j['actualizado_en'] as String)),
      eliminado: Value(j['eliminado'] as bool),
      version: Value(j['version'] as int),
      sincronizado: const Value(true),
      dispositivoId: Value(j['dispositivo_id'] as String?),
    );

VentaDetallesCompanion ventaDetalleDesdeRemoto(Map<String, dynamic> j) =>
    VentaDetallesCompanion.insert(
      id: j['id'] as String,
      tenantId: j['tenant_id'] as String,
      ventaId: j['venta_id'] as String,
      clasificacionId: j['clasificacion_id'] as String,
      cantidadCajas: j['cantidad_cajas'] as int,
      // Espejo exacto de ventaDetalleToJson(): Postgres devuelve
      // precio_unitario/subtotal como NUMERIC decimal — se reconvierte a
      // centavos entero aquí porque Drift local sigue guardando estos
      // campos en centavos (VentaDetallesCompanion no cambió).
      precioUnitarioCentavos:
          ((j['precio_unitario'] as num) * 100).round(),
      subtotalCentavos: ((j['subtotal'] as num) * 100).round(),
      creadoEn: Value(DateTime.parse(j['creado_en'] as String)),
      actualizadoEn: Value(DateTime.parse(j['actualizado_en'] as String)),
      eliminado: Value(j['eliminado'] as bool),
      version: Value(j['version'] as int),
      sincronizado: const Value(true),
      dispositivoId: Value(j['dispositivo_id'] as String?),
    );

AnulacionesVentaCompanion anulacionVentaDesdeRemoto(Map<String, dynamic> j) =>
    AnulacionesVentaCompanion.insert(
      id: j['id'] as String,
      tenantId: j['tenant_id'] as String,
      ventaId: j['venta_id'] as String,
      motivo: Value(j['motivo'] as String?),
      fecha: DateTime.parse(j['fecha'] as String),
      creadoEn: Value(DateTime.parse(j['creado_en'] as String)),
      actualizadoEn: Value(DateTime.parse(j['actualizado_en'] as String)),
      eliminado: Value(j['eliminado'] as bool),
      version: Value(j['version'] as int),
      sincronizado: const Value(true),
      dispositivoId: Value(j['dispositivo_id'] as String?),
    );