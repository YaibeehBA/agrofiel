import 'dart:convert';
import 'package:uuid/uuid.dart';

import 'database.dart';

const _uuid = Uuid();

/// Encola una operación pendiente de sincronizar. Debe llamarse SIEMPRE
/// dentro de la misma transacción Drift que la escritura de negocio  nunca por separado, para
/// no arriesgar una escritura de negocio sin su reflejo en el outbox.
///
/// `fila` es cualquier row de Drift generado (todos exponen `toJson()`).
Future<void> encolarOutbox(
  AppDatabase db, {
  required String tabla,
  required String registroId,
  required String operacion, // 'insert' | 'update'
  required Map<String, dynamic> payload,
}) async {
  await db.into(db.outboxSync).insert(
        OutboxSyncCompanion.insert(
          id: _uuid.v4(),
          tabla: tabla,
          registroId: registroId,
          operacion: operacion,
          payloadJson: jsonEncode(payload),
        ),
      );
}
