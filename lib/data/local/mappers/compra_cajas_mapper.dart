import 'package:drift/drift.dart';
import 'package:agrofield_app/domain/entities/compra_cajas.dart';
import 'package:agrofield_app/domain/value_objects/enums.dart';
import 'package:agrofield_app/domain/value_objects/dinero.dart';
import 'package:agrofield_app/domain/value_objects/sync_metadata.dart';

import '../database.dart';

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

// ---------------------------------------------------------- CompraCajas

CompraCajas compraCajasDesdeFila(CompraCajasRow fila) => CompraCajas(
      sync: SyncMetadata(
        id: fila.id,
        tenantId: fila.tenantId,
        creadoEn: fila.creadoEn,
        actualizadoEn: fila.actualizadoEn,
        eliminado: fila.eliminado,
        version: fila.version,
        sincronizado: fila.sincronizado,
        dispositivoId: fila.dispositivoId,
      ),
      cantidadCajas: fila.cantidadCajas,
      tipoCaja: TipoCajaCompra.fromValorDb(fila.tipoCaja),
      montoTotal: Dinero.desdeCentavos(fila.montoTotalCentavos),
      fecha: fila.fecha,
    );

ComprasCajasCompanion compraCajasACompanion(CompraCajas c) =>
    ComprasCajasCompanion.insert(
      id: c.sync.id,
      tenantId: c.sync.tenantId,
      cantidadCajas: c.cantidadCajas,
      tipoCaja: c.tipoCaja.valorDb,
      montoTotalCentavos: c.montoTotal.centavos,
      fecha: c.fecha,
      creadoEn: Value(c.sync.creadoEn),
      actualizadoEn: Value(c.sync.actualizadoEn),
      eliminado: Value(c.sync.eliminado),
      version: Value(c.sync.version),
      sincronizado: Value(c.sync.sincronizado),
      dispositivoId: Value(c.sync.dispositivoId),
    );

Map<String, dynamic> compraCajasToJson(CompraCajas c) => {
      ..._syncToJson(c.sync),
      'cantidad_cajas': c.cantidadCajas,
      'tipo_caja': c.tipoCaja.valorDb,
      'monto_total': c.montoTotal.centavos / 100,
      'fecha': c.fecha.toIso8601String(),
    };

ComprasCajasCompanion compraCajasDesdeRemoto(Map<String, dynamic> j) =>
    ComprasCajasCompanion.insert(
      id: j['id'] as String,
      tenantId: j['tenant_id'] as String,
      cantidadCajas: j['cantidad_cajas'] as int,
      tipoCaja: j['tipo_caja'] as String,
      montoTotalCentavos: ((j['monto_total'] as num) * 100).round(),
      fecha: DateTime.parse(j['fecha'] as String),
      creadoEn: Value(DateTime.parse(j['creado_en'] as String)),
      actualizadoEn: Value(DateTime.parse(j['actualizado_en'] as String)),
      eliminado: Value(j['eliminado'] as bool),
      version: Value(j['version'] as int),
      sincronizado: const Value(true),
      dispositivoId: Value(j['dispositivo_id'] as String?),
    );

// ----------------------------------------------------- AbonoCompraCajas

AbonoCompraCajas abonoCompraCajasDesdeFila(AbonoCompraCajasRow fila) =>
    AbonoCompraCajas(
      sync: SyncMetadata(
        id: fila.id,
        tenantId: fila.tenantId,
        creadoEn: fila.creadoEn,
        actualizadoEn: fila.actualizadoEn,
        eliminado: fila.eliminado,
        version: fila.version,
        sincronizado: fila.sincronizado,
        dispositivoId: fila.dispositivoId,
      ),
      compraCajasId: fila.compraCajasId,
      monto: Dinero.desdeCentavos(fila.montoCentavos),
      fecha: fila.fecha,
      nota: fila.nota,
    );

AbonosCompraCajasCompanion abonoCompraCajasACompanion(AbonoCompraCajas a) =>
    AbonosCompraCajasCompanion.insert(
      id: a.sync.id,
      tenantId: a.sync.tenantId,
      compraCajasId: a.compraCajasId,
      montoCentavos: a.monto.centavos,
      fecha: a.fecha,
      nota: Value(a.nota),
      creadoEn: Value(a.sync.creadoEn),
      actualizadoEn: Value(a.sync.actualizadoEn),
      eliminado: Value(a.sync.eliminado),
      version: Value(a.sync.version),
      sincronizado: Value(a.sync.sincronizado),
      dispositivoId: Value(a.sync.dispositivoId),
    );

Map<String, dynamic> abonoCompraCajasToJson(AbonoCompraCajas a) => {
      ..._syncToJson(a.sync),
      'compra_cajas_id': a.compraCajasId,
      'monto': a.monto.centavos / 100,
      'fecha': a.fecha.toIso8601String(),
      'nota': a.nota,
    };

AbonosCompraCajasCompanion abonoCompraCajasDesdeRemoto(Map<String, dynamic> j) =>
    AbonosCompraCajasCompanion.insert(
      id: j['id'] as String,
      tenantId: j['tenant_id'] as String,
      compraCajasId: j['compra_cajas_id'] as String,
      montoCentavos: ((j['monto'] as num) * 100).round(),
      fecha: DateTime.parse(j['fecha'] as String),
      nota: Value(j['nota'] as String?),
      creadoEn: Value(DateTime.parse(j['creado_en'] as String)),
      actualizadoEn: Value(DateTime.parse(j['actualizado_en'] as String)),
      eliminado: Value(j['eliminado'] as bool),
      version: Value(j['version'] as int),
      sincronizado: const Value(true),
      dispositivoId: Value(j['dispositivo_id'] as String?),
    );