import 'package:drift/drift.dart';
import 'package:agrofield_app/domain/entities/pago_mano_obra.dart';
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

PagoManoObra pagoManoObraDesdeFila(PagoManoObraRow fila,
        {bool anulado = false}) =>
    PagoManoObra(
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
      trabajadorId: fila.trabajadorId,
      actividadId: fila.actividadId,
      sectorId: fila.sectorId,
      loteId: fila.loteId,
      modalidad: ModalidadPago.fromValorDb(fila.modalidad),
      cantidad: fila.cantidad,
      valorUnitario: Dinero.desdeCentavos(fila.valorUnitarioCentavos),
      montoTotal: Dinero.desdeCentavos(fila.montoTotalCentavos),
      fecha: fila.fecha,
      anulado: anulado,
    );

PagosManoObraCompanion pagoManoObraACompanion(PagoManoObra p) =>
    PagosManoObraCompanion.insert(
      id: p.sync.id,
      tenantId: p.sync.tenantId,
      trabajadorId: p.trabajadorId,
      actividadId: p.actividadId,
      sectorId: Value(p.sectorId),
      loteId: Value(p.loteId),
      modalidad: p.modalidad.valorDb,
      cantidad: p.cantidad,
      valorUnitarioCentavos: p.valorUnitario.centavos,
      montoTotalCentavos: p.montoTotal.centavos,
      fecha: p.fecha,
      creadoEn: Value(p.sync.creadoEn),
      actualizadoEn: Value(p.sync.actualizadoEn),
      eliminado: Value(p.sync.eliminado),
      version: Value(p.sync.version),
      sincronizado: Value(p.sync.sincronizado),
      dispositivoId: Value(p.sync.dispositivoId),
    );

Map<String, dynamic> pagoManoObraToJson(PagoManoObra p) => {
      ..._syncToJson(p.sync),
      'trabajador_id': p.trabajadorId,
      'actividad_id': p.actividadId,
      'sector_id': p.sectorId,
      'lote_id': p.loteId,
      'modalidad': p.modalidad.valorDb,
      'cantidad': p.cantidad,
      'valor_unitario': p.valorUnitario.centavos / 100,
      'monto_total': p.montoTotal.centavos / 100,
      'fecha': p.fecha.toIso8601String(),
    };

AnulacionPagoManoObra anulacionPagoManoObraDesdeFila(
        AnulacionPagoManoObraRow fila) =>
    AnulacionPagoManoObra(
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
      pagoId: fila.pagoId,
      motivo: fila.motivo,
      fecha: fila.fecha,
    );

AnulacionesPagoManoObraCompanion anulacionPagoManoObraACompanion(
        AnulacionPagoManoObra a) =>
    AnulacionesPagoManoObraCompanion.insert(
      id: a.sync.id,
      tenantId: a.sync.tenantId,
      pagoId: a.pagoId,
      motivo: Value(a.motivo),
      fecha: a.fecha,
      creadoEn: Value(a.sync.creadoEn),
      actualizadoEn: Value(a.sync.actualizadoEn),
      eliminado: Value(a.sync.eliminado),
      version: Value(a.sync.version),
      sincronizado: Value(a.sync.sincronizado),
      dispositivoId: Value(a.sync.dispositivoId),
    );

Map<String, dynamic> anulacionPagoManoObraToJson(AnulacionPagoManoObra a) => {
      ..._syncToJson(a.sync),
      'pago_id': a.pagoId,
      'motivo': a.motivo,
      'fecha': a.fecha.toIso8601String(),
    };

PagosManoObraCompanion pagoManoObraDesdeRemoto(Map<String, dynamic> j) =>
    PagosManoObraCompanion.insert(
      id: j['id'] as String,
      tenantId: j['tenant_id'] as String,
      trabajadorId: j['trabajador_id'] as String,
      actividadId: j['actividad_id'] as String,
      sectorId: Value(j['sector_id'] as String?),
      loteId: Value(j['lote_id'] as String?),
      modalidad: j['modalidad'] as String,
      cantidad: (j['cantidad'] as num).toDouble(),
      // Espejo de pagoManoObraToJson(): Postgres devuelve decimal.
      valorUnitarioCentavos: ((j['valor_unitario'] as num) * 100).round(),
      montoTotalCentavos: ((j['monto_total'] as num) * 100).round(),
      fecha: DateTime.parse(j['fecha'] as String),
      creadoEn: Value(DateTime.parse(j['creado_en'] as String)),
      actualizadoEn: Value(DateTime.parse(j['actualizado_en'] as String)),
      eliminado: Value(j['eliminado'] as bool),
      version: Value(j['version'] as int),
      sincronizado: const Value(true),
      dispositivoId: Value(j['dispositivo_id'] as String?),
    );

AnulacionesPagoManoObraCompanion anulacionPagoManoObraDesdeRemoto(
        Map<String, dynamic> j) =>
    AnulacionesPagoManoObraCompanion.insert(
      id: j['id'] as String,
      tenantId: j['tenant_id'] as String,
      pagoId: j['pago_id'] as String,
      motivo: Value(j['motivo'] as String?),
      fecha: DateTime.parse(j['fecha'] as String),
      creadoEn: Value(DateTime.parse(j['creado_en'] as String)),
      actualizadoEn: Value(DateTime.parse(j['actualizado_en'] as String)),
      eliminado: Value(j['eliminado'] as bool),
      version: Value(j['version'] as int),
      sincronizado: const Value(true),
      dispositivoId: Value(j['dispositivo_id'] as String?),
    );