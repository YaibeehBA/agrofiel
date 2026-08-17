import 'package:drift/drift.dart';
import 'package:agrofield_app/domain/entities/merma.dart';
import 'package:agrofield_app/domain/value_objects/cantidad_cajas.dart';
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

Merma mermaDesdeFila(MermaRow fila) => Merma(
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
      cantidadCajas: CantidadCajas(fila.cantidadCajas),
      motivo: fila.motivo,
      fecha: fila.fecha,
    );

MermasCompanion mermaACompanion(Merma m) => MermasCompanion.insert(
      id: m.sync.id,
      tenantId: m.sync.tenantId,
      loteId: m.loteId,
      clasificacionId: m.clasificacionId,
      cantidadCajas: m.cantidadCajas.valor,
      motivo: Value(m.motivo),
      fecha: m.fecha,
      creadoEn: Value(m.sync.creadoEn),
      actualizadoEn: Value(m.sync.actualizadoEn),
      eliminado: Value(m.sync.eliminado),
      version: Value(m.sync.version),
      sincronizado: Value(m.sync.sincronizado),
      dispositivoId: Value(m.sync.dispositivoId),
    );

Map<String, dynamic> mermaToJson(Merma m) => {
      ..._syncToJson(m.sync),
      'lote_id': m.loteId,
      'clasificacion_id': m.clasificacionId,
      'cantidad_cajas': m.cantidadCajas.valor,
      'motivo': m.motivo,
      'fecha': m.fecha.toIso8601String(),
    };

MermasCompanion mermaDesdeRemoto(Map<String, dynamic> j) => MermasCompanion.insert(
      id: j['id'] as String,
      tenantId: j['tenant_id'] as String,
      loteId: j['lote_id'] as String,
      clasificacionId: j['clasificacion_id'] as String,
      cantidadCajas: j['cantidad_cajas'] as int,
      motivo: Value(j['motivo'] as String?),
      fecha: DateTime.parse(j['fecha'] as String),
      creadoEn: Value(DateTime.parse(j['creado_en'] as String)),
      actualizadoEn: Value(DateTime.parse(j['actualizado_en'] as String)),
      eliminado: Value(j['eliminado'] as bool),
      version: Value(j['version'] as int),
      sincronizado: const Value(true),
      dispositivoId: Value(j['dispositivo_id'] as String?),
    );
