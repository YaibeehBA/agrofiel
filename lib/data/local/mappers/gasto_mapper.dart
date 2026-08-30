import 'package:drift/drift.dart';
import 'package:agrofield_app/domain/entities/gasto.dart';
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

Gasto gastoDesdeFila(GastoRow fila, {bool anulado = false}) => Gasto(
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
      categoriaId: fila.categoriaId,
      sectorId: fila.sectorId,
      loteId: fila.loteId,
      descripcion: fila.descripcion,
      monto: Dinero.desdeCentavos(fila.montoCentavos),
      fecha: fila.fecha,
      anulado: anulado,
    );

GastosCompanion gastoACompanion(Gasto g) => GastosCompanion.insert(
      id: g.sync.id,
      tenantId: g.sync.tenantId,
      categoriaId: g.categoriaId,
      sectorId: Value(g.sectorId),
      loteId: Value(g.loteId),
      descripcion: Value(g.descripcion),
      montoCentavos: g.monto.centavos,
      fecha: g.fecha,
      creadoEn: Value(g.sync.creadoEn),
      actualizadoEn: Value(g.sync.actualizadoEn),
      eliminado: Value(g.sync.eliminado),
      version: Value(g.sync.version),
      sincronizado: Value(g.sync.sincronizado),
      dispositivoId: Value(g.sync.dispositivoId),
    );

Map<String, dynamic> gastoToJson(Gasto g) => {
      ..._syncToJson(g.sync),
      'categoria_id': g.categoriaId,
      'sector_id': g.sectorId,
      'lote_id': g.loteId,
      'descripcion': g.descripcion,
      // La columna real en Postgres es `monto NUMERIC(12,2)` — no
      // `monto_centavos`. El VO Dinero sigue en centavos internamente y en
      // Drift local (sin cambios); esta conversión solo ocurre hacia
      // Supabase (mismo patrón que venta_detalles).
      'monto': g.monto.centavos / 100,
      'fecha': g.fecha.toIso8601String(),
    };

AnulacionGasto anulacionGastoDesdeFila(AnulacionGastoRow fila) =>
    AnulacionGasto(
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
      gastoId: fila.gastoId,
      motivo: fila.motivo,
      fecha: fila.fecha,
    );

AnulacionesGastoCompanion anulacionGastoACompanion(AnulacionGasto a) =>
    AnulacionesGastoCompanion.insert(
      id: a.sync.id,
      tenantId: a.sync.tenantId,
      gastoId: a.gastoId,
      motivo: Value(a.motivo),
      fecha: a.fecha,
      creadoEn: Value(a.sync.creadoEn),
      actualizadoEn: Value(a.sync.actualizadoEn),
      eliminado: Value(a.sync.eliminado),
      version: Value(a.sync.version),
      sincronizado: Value(a.sync.sincronizado),
      dispositivoId: Value(a.sync.dispositivoId),
    );

Map<String, dynamic> anulacionGastoToJson(AnulacionGasto a) => {
      ..._syncToJson(a.sync),
      'gasto_id': a.gastoId,
      'motivo': a.motivo,
      'fecha': a.fecha.toIso8601String(),
    };

GastosCompanion gastoDesdeRemoto(Map<String, dynamic> j) => GastosCompanion.insert(
      id: j['id'] as String,
      tenantId: j['tenant_id'] as String,
      categoriaId: j['categoria_id'] as String,
      sectorId: Value(j['sector_id'] as String?),
      loteId: Value(j['lote_id'] as String?),
      descripcion: Value(j['descripcion'] as String?),
      // Espejo de gastoToJson(): Postgres devuelve `monto` decimal,
      // Drift local sigue guardando centavos entero.
      montoCentavos: ((j['monto'] as num) * 100).round(),
      fecha: DateTime.parse(j['fecha'] as String),
      creadoEn: Value(DateTime.parse(j['creado_en'] as String)),
      actualizadoEn: Value(DateTime.parse(j['actualizado_en'] as String)),
      eliminado: Value(j['eliminado'] as bool),
      version: Value(j['version'] as int),
      sincronizado: const Value(true),
      dispositivoId: Value(j['dispositivo_id'] as String?),
    );

AnulacionesGastoCompanion anulacionGastoDesdeRemoto(Map<String, dynamic> j) =>
    AnulacionesGastoCompanion.insert(
      id: j['id'] as String,
      tenantId: j['tenant_id'] as String,
      gastoId: j['gasto_id'] as String,
      motivo: Value(j['motivo'] as String?),
      fecha: DateTime.parse(j['fecha'] as String),
      creadoEn: Value(DateTime.parse(j['creado_en'] as String)),
      actualizadoEn: Value(DateTime.parse(j['actualizado_en'] as String)),
      eliminado: Value(j['eliminado'] as bool),
      version: Value(j['version'] as int),
      sincronizado: const Value(true),
      dispositivoId: Value(j['dispositivo_id'] as String?),
    );