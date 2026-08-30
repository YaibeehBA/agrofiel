import 'package:drift/drift.dart';
import 'package:agrofield_app/domain/entities/ajuste_cosecha.dart';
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

AjusteCosecha ajusteCosechaDesdeFila(AjusteCosechaRow fila) => AjusteCosecha(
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
      loteId: fila.loteId,
      clasificacionId: fila.clasificacionId,
      diferenciaCajas: fila.diferenciaCajas,
      motivo: fila.motivo,
      fecha: fila.fecha,
    );

AjustesCosechaCompanion ajusteCosechaACompanion(AjusteCosecha a) =>
    AjustesCosechaCompanion.insert(
      id: a.sync.id,
      tenantId: a.sync.tenantId,
      loteId: a.loteId,
      clasificacionId: a.clasificacionId,
      diferenciaCajas: a.diferenciaCajas,
      motivo: Value(a.motivo),
      fecha: a.fecha,
      creadoEn: Value(a.sync.creadoEn),
      actualizadoEn: Value(a.sync.actualizadoEn),
      eliminado: Value(a.sync.eliminado),
      version: Value(a.sync.version),
      sincronizado: Value(a.sync.sincronizado),
      dispositivoId: Value(a.sync.dispositivoId),
    );

Map<String, dynamic> ajusteCosechaToJson(AjusteCosecha a) => {
      ..._syncToJson(a.sync),
      'lote_id': a.loteId,
      'clasificacion_id': a.clasificacionId,
      'diferencia_cajas': a.diferenciaCajas,
      'motivo': a.motivo,
      'fecha': a.fecha.toIso8601String(),
    };

AjustesCosechaCompanion ajusteCosechaDesdeRemoto(Map<String, dynamic> j) =>
    AjustesCosechaCompanion.insert(
      id: j['id'] as String,
      tenantId: j['tenant_id'] as String,
      loteId: j['lote_id'] as String,
      clasificacionId: j['clasificacion_id'] as String,
      diferenciaCajas: j['diferencia_cajas'] as int,
      motivo: Value(j['motivo'] as String?),
      fecha: DateTime.parse(j['fecha'] as String),
      creadoEn: Value(DateTime.parse(j['creado_en'] as String)),
      actualizadoEn: Value(DateTime.parse(j['actualizado_en'] as String)),
      eliminado: Value(j['eliminado'] as bool),
      version: Value(j['version'] as int),
      sincronizado: const Value(true),
      dispositivoId: Value(j['dispositivo_id'] as String?),
    );
