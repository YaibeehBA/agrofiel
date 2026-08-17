import 'package:drift/drift.dart';
import 'package:agrofield_app/domain/entities/catalogos.dart';
import 'package:agrofield_app/domain/repositories/repositorios_catalogo.dart';

import '../local/database.dart';
import '../local/mappers/catalogos_mapper.dart';
import '../local/outbox_writer.dart';

class ClienteRepositoryImpl implements ClienteRepository {
  final AppDatabase _db;
  ClienteRepositoryImpl(this._db);

  @override
  Future<void> crear(Cliente cliente) async {
    await _db.transaction(() async {
      await _db.into(_db.clientes).insert(clienteACompanion(cliente));
      await encolarOutbox(
        _db,
        tabla: 'clientes',
        registroId: cliente.sync.id,
        operacion: 'insert',
        payload: clienteToJson(cliente),
      );
    });
  }

  @override
  Future<void> actualizar(Cliente cliente) async {
    await _db.transaction(() async {
      final companion = clienteACompanion(cliente);
      await (_db.update(_db.clientes)
            ..where((t) => t.id.equals(cliente.sync.id)))
          .write(companion);
      await encolarOutbox(
        _db,
        tabla: 'clientes',
        registroId: cliente.sync.id,
        operacion: 'update',
        payload: clienteToJson(cliente),
      );
    });
  }

  @override
  Future<void> eliminar(String id) async {
    await _db.transaction(() async {
      final ahora = DateTime.now();
      final companion = ClientesCompanion(
        eliminado: const Value(true),
        actualizadoEn: Value(ahora),
        sincronizado: const Value(false),
      );
      await (_db.update(_db.clientes)..where((t) => t.id.equals(id)))
          .write(companion);
      await encolarOutbox(
        _db,
        tabla: 'clientes',
        registroId: id,
        operacion: 'update',
        payload: {
          'id': id,
          'eliminado': true,
          'actualizado_en': ahora.toIso8601String(),
          'sincronizado': false,
        },
      );
    });
  }

  @override
  Future<List<Cliente>> obtenerActivos(String tenantId) async {
    final filas = await (_db.select(_db.clientes)
          ..where((t) =>
              t.tenantId.equals(tenantId) &
              t.eliminado.equals(false) &
              t.activo.equals(true)))
        .get();
    return filas.map(clienteDesdeFila).toList();
  }
}
