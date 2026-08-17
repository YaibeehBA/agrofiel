import 'package:drift/drift.dart';
import 'package:agrofield_app/domain/entities/lote.dart';
import 'package:agrofield_app/domain/value_objects/enums.dart';
import 'package:agrofield_app/domain/value_objects/cantidad_cajas.dart';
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

/// El agregado completo (Lote + sus LoteClasificacion) se ensambla en el
/// repositorio, no aquí — este mapper solo traduce filas sueltas.
Lote loteDesdeFila(LoteRow fila, {List<LoteClasificacion> clasificaciones = const []}) =>
    Lote(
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
      cultivoId: fila.cultivoId,
      sectorId: fila.sectorId,
      fechaCosecha: fila.fechaCosecha,
      estado: EstadoLote.fromValorDb(fila.estado),
      cajasCosechadasTotal: CantidadCajas(fila.cajasCosechadasTotal),
      clasificaciones: clasificaciones,
    );

LotesCompanion loteACompanion(Lote l) => LotesCompanion.insert(
      id: l.sync.id,
      tenantId: l.sync.tenantId,
      cultivoId: l.cultivoId,
      sectorId: l.sectorId,
      fechaCosecha: l.fechaCosecha,
      estado: Value(l.estado.valorDb),
      cajasCosechadasTotal: Value(l.cajasCosechadasTotal.valor),
      creadoEn: Value(l.sync.creadoEn),
      actualizadoEn: Value(l.sync.actualizadoEn),
      eliminado: Value(l.sync.eliminado),
      version: Value(l.sync.version),
      sincronizado: Value(l.sync.sincronizado),
      dispositivoId: Value(l.sync.dispositivoId),
    );

Map<String, dynamic> loteToJson(Lote l) => {
      ..._syncToJson(l.sync),
      'cultivo_id': l.cultivoId,
      'sector_id': l.sectorId,
      'fecha_cosecha': l.fechaCosecha.toIso8601String(),
      'estado': l.estado.valorDb,
      'cajas_cosechadas_total': l.cajasCosechadasTotal.valor,
    };

LoteClasificacion loteClasificacionDesdeFila(LoteClasificacionRow fila) =>
    LoteClasificacion(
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
      clasificacionId: fila.clasificacionId,
      cantidadCajas: CantidadCajas(fila.cantidadCajas),
    );

LoteClasificacionesCompanion loteClasificacionACompanion(
        LoteClasificacion lc) =>
    LoteClasificacionesCompanion.insert(
      id: lc.sync.id,
      tenantId: lc.sync.tenantId,
      loteId: lc.loteId,
      clasificacionId: lc.clasificacionId,
      cantidadCajas: lc.cantidadCajas.valor,
      creadoEn: Value(lc.sync.creadoEn),
      actualizadoEn: Value(lc.sync.actualizadoEn),
      eliminado: Value(lc.sync.eliminado),
      version: Value(lc.sync.version),
      sincronizado: Value(lc.sync.sincronizado),
      dispositivoId: Value(lc.sync.dispositivoId),
    );

Map<String, dynamic> loteClasificacionToJson(LoteClasificacion lc) => {
      ..._syncToJson(lc.sync),
      'lote_id': lc.loteId,
      'clasificacion_id': lc.clasificacionId,
      'cantidad_cajas': lc.cantidadCajas.valor,
    };

// ===================================================================
// PULL: JSON remoto -> Companion local (ver nota en catalogos_mapper.dart)
// ===================================================================

LotesCompanion loteDesdeRemoto(Map<String, dynamic> j) => LotesCompanion.insert(
      id: j['id'] as String,
      tenantId: j['tenant_id'] as String,
      cultivoId: j['cultivo_id'] as String,
      sectorId: j['sector_id'] as String,
      fechaCosecha: DateTime.parse(j['fecha_cosecha'] as String),
      estado: Value(j['estado'] as String),
      cajasCosechadasTotal: Value(j['cajas_cosechadas_total'] as int),
      creadoEn: Value(DateTime.parse(j['creado_en'] as String)),
      actualizadoEn: Value(DateTime.parse(j['actualizado_en'] as String)),
      eliminado: Value(j['eliminado'] as bool),
      version: Value(j['version'] as int),
      sincronizado: const Value(true),
      dispositivoId: Value(j['dispositivo_id'] as String?),
    );

LoteClasificacionesCompanion loteClasificacionDesdeRemoto(
        Map<String, dynamic> j) =>
    LoteClasificacionesCompanion.insert(
      id: j['id'] as String,
      tenantId: j['tenant_id'] as String,
      loteId: j['lote_id'] as String,
      clasificacionId: j['clasificacion_id'] as String,
      cantidadCajas: j['cantidad_cajas'] as int,
      creadoEn: Value(DateTime.parse(j['creado_en'] as String)),
      actualizadoEn: Value(DateTime.parse(j['actualizado_en'] as String)),
      eliminado: Value(j['eliminado'] as bool),
      version: Value(j['version'] as int),
      sincronizado: const Value(true),
      dispositivoId: Value(j['dispositivo_id'] as String?),
    );
