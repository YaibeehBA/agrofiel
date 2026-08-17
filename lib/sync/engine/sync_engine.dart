import 'dart:convert';
import 'package:drift/drift.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../data/local/database.dart';
import '../../data/remote/supabase_remote_writer.dart';
import '../pull/pull_service.dart';
import 'resolvedor_conflictos_catalogo.dart';
import 'marcar_fila_sincronizada.dart';

class SyncResultado {
  final int exitosos;
  final int fallidos;
  final DateTime? pospuestaHasta;

  const SyncResultado({this.exitosos = 0, this.fallidos = 0})
      : pospuestaHasta = null;

  const SyncResultado.pospuesta(DateTime hasta)
      : exitosos = 0,
        fallidos = 0,
        pospuestaHasta = hasta;
}

/// Orquestador central de sincronización. 
/// Procesa `outbox_sync` por lotes de tamaño
/// fijo, con 3 casos especiales antes de hacer un envío genérico:
///
/// 1. Cierre de lote (`tabla == 'lotes'` con `estado == 'cerrado'`): se
///    revalida en el servidor vía RPC (`cerrar_lote_validado`), no como
///    UPDATE genérico — el cliente no es la autoridad final aquí.
/// 2. UPDATE de catálogo: pasa por `ResolvedorConflictosCatalogo` (LWW).
/// 3. Todo lo demás (inserts append-only, resto de updates): envío directo.
///
/// Backoff exponencial (5s, 15s, 45s, tope 5 min) se aplica a nivel de
/// CICLO completo, no por fila individual — si el ciclo tuvo al menos un
/// fallo, el próximo `sincronizar()` automático espera ese tiempo antes de
/// reintentar (`forzar: true` lo salta, para el botón de "reintentar ahora"
/// de la UI).
class SyncEngine {
  final AppDatabase _db;
  final SupabaseRemoteWriter _remoteWriter;
  final ResolvedorConflictosCatalogo _resolvedorConflictos;
  final SupabaseClient _client;
  final PullService _pullService;

  static const _tamanoLote = 50;
  static const _umbralIntentos = 10;
  static const _backoffs = [
    Duration(seconds: 5),
    Duration(seconds: 15),
    Duration(seconds: 45),
    Duration(minutes: 5),
  ];

  int _fallosConsecutivos = 0;
  DateTime? _proximoIntentoPermitido;

  SyncEngine(
    this._db,
    this._remoteWriter,
    this._resolvedorConflictos,
    this._client,
    this._pullService,
  );

  Future<SyncResultado> sincronizar({bool forzar = false}) async {
    if (!forzar &&
        _proximoIntentoPermitido != null &&
        DateTime.now().isBefore(_proximoIntentoPermitido!)) {
      return SyncResultado.pospuesta(_proximoIntentoPermitido!);
    }

    var exitosos = 0;
    var fallidos = 0;

    // Pull primero: trae cambios remotos (de otro dispositivo, o del mismo
    // usuario tras reinstalar) antes de intentar subir lo pendiente. Un
    // fallo de pull (ej. sin red a mitad de sync) no bloquea el push — se
    // cuenta como fallo para el backoff, pero el ciclo de push igual corre
    // con lo que ya había local.
    try {
      await _pullService.sincronizarTodo();
    } catch (_) {
      fallidos++;
    }

    while (true) {
      final lote = await _obtenerLotePendiente();
      if (lote.isEmpty) break;

      for (final entrada in lote) {
        try {
          await _procesarEntrada(entrada);
          await marcarFilaComoSincronizada(_db, entrada.tabla, entrada.registroId);
          await _eliminarDeOutbox(entrada.id);
          exitosos++;
        } catch (e) {
          fallidos++;
          await _registrarFallo(entrada.id, e.toString());
        }
      }

      // Si el lote completo falló (0 éxitos en esta vuelta), no seguir
      // pidiendo más lotes en el mismo ciclo — probablemente es un problema
      // de red, no de datos puntuales. Se reintenta en el próximo ciclo
      // según el backoff.
      if (lote.isNotEmpty && exitosos == 0 && fallidos > 0) break;
    }

    if (fallidos > 0) {
      _fallosConsecutivos++;
      final indice = (_fallosConsecutivos - 1).clamp(0, _backoffs.length - 1);
      _proximoIntentoPermitido = DateTime.now().add(_backoffs[indice]);
    } else {
      _fallosConsecutivos = 0;
      _proximoIntentoPermitido = null;
    }

    return SyncResultado(exitosos: exitosos, fallidos: fallidos);
  }

  Future<void> _procesarEntrada(OutboxSyncRow entrada) async {
    final payload = jsonDecode(entrada.payloadJson) as Map<String, dynamic>;

    final esCierreDeLote = entrada.tabla == 'lotes' &&
        entrada.operacion == 'update' &&
        payload['estado'] == 'cerrado';

    if (esCierreDeLote) {
      await _client.rpc('cerrar_lote_validado', params: {
        'p_lote_id': payload['id'],
      });
      return;
    }

    final esUpdateDeCatalogo = entrada.operacion == 'update' &&
        _resolvedorConflictos.esCatalogo(entrada.tabla);

    if (esUpdateDeCatalogo) {
      final versionLocal = payload['version'] as int;
      final aplicar = await _resolvedorConflictos.debeAplicarUpdate(
        tabla: entrada.tabla,
        id: payload['id'] as String,
        versionLocal: versionLocal,
      );
      if (!aplicar) {
        // Servidor gana: el cambio local se descarta, pero se considera
        // "resuelto" — no se reintenta indefinidamente un conflicto que ya
        // se resolvió (aunque no a favor del cliente).
        return;
      }
    }

    await _remoteWriter.enviar(
      tabla: entrada.tabla,
      operacion: entrada.operacion,
      payload: payload,
    );
  }

  Future<List<OutboxSyncRow>> _obtenerLotePendiente() {
    return (_db.select(_db.outboxSync)
          ..where((t) => t.intentos.isSmallerThanValue(_umbralIntentos))
          ..orderBy([(t) => OrderingTerm.asc(t.creadoEn)])
          ..limit(_tamanoLote))
        .get();
  }

  Future<void> _eliminarDeOutbox(String id) =>
      (_db.delete(_db.outboxSync)..where((t) => t.id.equals(id))).go();

  Future<void> _registrarFallo(String id, String error) async {
    final actual = await (_db.select(_db.outboxSync)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    if (actual == null) return;

    await (_db.update(_db.outboxSync)..where((t) => t.id.equals(id))).write(
      OutboxSyncCompanion(
        intentos: Value(actual.intentos + 1),
        ultimoError: Value(error),
      ),
    );
  }
}
