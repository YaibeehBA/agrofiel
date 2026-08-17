import 'package:drift/drift.dart';
import 'package:agrofield_app/domain/entities/compra_cajas.dart';
import 'package:agrofield_app/domain/repositories/repositorios_transaccionales.dart';

import '../local/database.dart';
import '../local/mappers/compra_cajas_mapper.dart';
import '../local/outbox_writer.dart';

class AbonoCompraCajasRepositoryImpl implements AbonoCompraCajasRepository {
  final AppDatabase _db;
  AbonoCompraCajasRepositoryImpl(this._db);

  @override
  Future<void> registrarAbono(AbonoCompraCajas abono) async {
    await _db.transaction(() async {
      final companion = abonoCompraCajasACompanion(abono);
      await _db.into(_db.abonosCompraCajas).insert(companion);
      await encolarOutbox(
        _db,
        tabla: 'abonos_compra_cajas',
        registroId: abono.sync.id,
        operacion: 'insert',
        payload: abonoCompraCajasToJson(abono),
      );
    });
  }

  @override
  Future<List<AbonoCompraCajas>> obtenerPorCompra(String compraCajasId) async {
    final filas = await (_db.select(_db.abonosCompraCajas)
          ..where((t) =>
              t.compraCajasId.equals(compraCajasId) & t.eliminado.equals(false)))
        .get();
    return filas.map(abonoCompraCajasDesdeFila).toList();
  }
}
