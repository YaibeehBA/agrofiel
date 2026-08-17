import 'package:drift/drift.dart';
import 'package:agrofield_app/domain/entities/movimiento_caja.dart';
import 'package:agrofield_app/domain/value_objects/enums.dart';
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

MovimientoCaja movimientoCajaDesdeFila(MovimientoCajaRow fila) =>
    MovimientoCaja(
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
      tipoMovimiento: TipoMovimientoCaja.fromValorDb(fila.tipoMovimiento),
      cantidad: fila.cantidad,
      fecha: fila.fecha,
      referenciaTipo: fila.referenciaTipo,
      referenciaId: fila.referenciaId,
    );

MovimientosCajaCompanion movimientoCajaACompanion(MovimientoCaja m) =>
    MovimientosCajaCompanion.insert(
      id: m.sync.id,
      tenantId: m.sync.tenantId,
      tipoMovimiento: m.tipoMovimiento.valorDb,
      cantidad: m.cantidad,
      fecha: m.fecha,
      referenciaTipo: Value(m.referenciaTipo),
      referenciaId: Value(m.referenciaId),
      creadoEn: Value(m.sync.creadoEn),
      actualizadoEn: Value(m.sync.actualizadoEn),
      eliminado: Value(m.sync.eliminado),
      version: Value(m.sync.version),
      sincronizado: Value(m.sync.sincronizado),
      dispositivoId: Value(m.sync.dispositivoId),
    );

Map<String, dynamic> movimientoCajaToJson(MovimientoCaja m) => {
      ..._syncToJson(m.sync),
      'tipo_movimiento': m.tipoMovimiento.valorDb,
      'cantidad': m.cantidad,
      'fecha': m.fecha.toIso8601String(),
      'referencia_tipo': m.referenciaTipo,
      'referencia_id': m.referenciaId,
    };

MovimientosCajaCompanion movimientoCajaDesdeRemoto(Map<String, dynamic> j) =>
    MovimientosCajaCompanion.insert(
      id: j['id'] as String,
      tenantId: j['tenant_id'] as String,
      tipoMovimiento: j['tipo_movimiento'] as String,
      cantidad: j['cantidad'] as int,
      fecha: DateTime.parse(j['fecha'] as String),
      referenciaTipo: Value(j['referencia_tipo'] as String?),
      referenciaId: Value(j['referencia_id'] as String?),
      creadoEn: Value(DateTime.parse(j['creado_en'] as String)),
      actualizadoEn: Value(DateTime.parse(j['actualizado_en'] as String)),
      eliminado: Value(j['eliminado'] as bool),
      version: Value(j['version'] as int),
      sincronizado: const Value(true),
      dispositivoId: Value(j['dispositivo_id'] as String?),
    );
