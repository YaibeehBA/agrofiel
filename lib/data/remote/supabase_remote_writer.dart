import 'package:supabase_flutter/supabase_flutter.dart';

/// Nota de diseño: NO se crean DTOs separados por tabla aquí. Las funciones
/// `xToJson()` de cada mapper  ya producen exactamente el shape que
/// espera Postgres (snake_case, mismos nombres de columna del DDL) — crear
/// una clase DTO adicional solo duplicaría esa serialización con otro lugar
/// más para que se desincronice. Este archivo consume esos mismos
/// `Map<String, dynamic>` directamente.
///
/// Espeja la semántica de `outbox_sync.operacion`  'insert' o
/// 'update'. El motor de sincronización  es quien decide cuándo
/// llamar a `enviar()` — este archivo no sabe nada de reintentos, backoff,
/// ni resolución de conflictos, solo ejecuta una operación remota.
class SupabaseRemoteWriter {
  final SupabaseClient _client;
  SupabaseRemoteWriter(this._client);

  Future<void> enviar({
    required String tabla,
    required String operacion, // 'insert' | 'update'
    required Map<String, dynamic> payload,
  }) async {
    switch (operacion) {
      case 'insert':
        // `ignoreDuplicates: true` hace el insert idempotente: si este
        // registro ya llegó en un intento anterior (la escritura remota tuvo
        // éxito pero la confirmación local del outbox falló antes de
        // marcarse), el reintento no falla ni duplica la fila. El UUID
        // generado en cliente  es lo que hace esto posible.
        await _client
            .from(tabla)
            .upsert(payload, onConflict: 'id', ignoreDuplicates: true);
        break;

      case 'update':
        // UPDATE real, NUNCA upsert. Los payloads de actualización suelen
        // ser parciales (ej. un soft-delete solo manda id/eliminado/
        // actualizado_en/sincronizado — ver *_repository_impl.dart de
        // catálogos). Un upsert con columnas NOT NULL ausentes
        // (ej. `nombre`) rompería la rama INSERT implícita del ON CONFLICT
        // si Postgres decidiera validarla. UPDATE ... WHERE id = ... nunca
        // inserta, así que ese problema no existe.
        final id = payload['id'] as String;
        final resto = Map<String, dynamic>.from(payload)..remove('id');
        await _client.from(tabla).update(resto).eq('id', id);
        break;

      default:
        throw ArgumentError('Operación de outbox desconocida: $operacion');
    }
  }

  /// Trae filas de una tabla para el tenant actual, opcionalmente solo las
  /// modificadas después de `desde` (pull incremental — ver `PullService`
  /// en `lib/sync/pull/`). Sin `desde`, trae la tabla completa (usado en la
  /// primera sincronización de un dispositivo nuevo, cuando no hay cursor
  /// todavía).
  Future<List<Map<String, dynamic>>> obtenerFilasDesde({
    required String tabla,
    required String tenantId,
    DateTime? desde,
  }) async {
    var query = _client.from(tabla).select().eq('tenant_id', tenantId);
    if (desde != null) {
      query = query.gt('actualizado_en', desde.toIso8601String());
    }
    final respuesta = await query;
    return List<Map<String, dynamic>>.from(respuesta);
  }
}
