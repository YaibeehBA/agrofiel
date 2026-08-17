import 'package:drift/drift.dart';
import 'package:agrofield_app/domain/entities/lote.dart';
import 'package:agrofield_app/domain/repositories/repositorios_transaccionales.dart';

import '../local/database.dart';
import '../local/mappers/lote_mapper.dart';
import '../local/outbox_writer.dart';

/// Nota de límite de agregado: este repositorio persiste Lote +
/// LoteClasificacion únicamente. La creación del MovimientoCaja
/// 'salida_cosecha' correspondiente NO ocurre aquí — es responsabilidad del
/// caso de uso `RegistrarCosecha`, que orquesta ambos repositorios.
/// Esto respeta el límite del agregado definido en la sección 2 de
/// arquitectura planteada: Lote y MovimientoCaja son aggregate roots
/// distintos y no deben escribirse el uno dentro del otro.
class LoteRepositoryImpl implements LoteRepository {
  final AppDatabase _db;
  LoteRepositoryImpl(this._db);

  @override
  Future<void> registrarCosecha(Lote lote) async {
    await _db.transaction(() async {
      final companionLote = loteACompanion(lote);
      await _db.into(_db.lotes).insert(companionLote);
      await encolarOutbox(
        _db,
        tabla: 'lotes',
        registroId: lote.sync.id,
        operacion: 'insert',
        payload: loteToJson(lote),
      );

      for (final clasificacion in lote.clasificaciones) {
        final companionClas = loteClasificacionACompanion(clasificacion);
        await _db.into(_db.loteClasificaciones).insert(companionClas);
        await encolarOutbox(
          _db,
          tabla: 'lote_clasificaciones',
          registroId: clasificacion.sync.id,
          operacion: 'insert',
          payload: loteClasificacionToJson(clasificacion),
        );
      }
    });
  }

  @override
  Future<void> actualizarEstado(String loteId, Lote loteActualizado) async {
    await _db.transaction(() async {
      final companion = loteACompanion(loteActualizado);
      await (_db.update(_db.lotes)..where((t) => t.id.equals(loteId)))
          .write(companion);
      await encolarOutbox(
        _db,
        tabla: 'lotes',
        registroId: loteId,
        operacion: 'update',
        payload: loteToJson(loteActualizado),
      );
    });
  }

  @override
  Future<Lote?> obtenerPorId(String loteId) async {
    final filaLote = await (_db.select(_db.lotes)
          ..where((t) => t.id.equals(loteId)))
        .getSingleOrNull();
    if (filaLote == null) return null;

    final filasClas = await (_db.select(_db.loteClasificaciones)
          ..where((t) => t.loteId.equals(loteId) & t.eliminado.equals(false)))
        .get();

    return loteDesdeFila(
      filaLote,
      clasificaciones: filasClas.map(loteClasificacionDesdeFila).toList(),
    );
  }

  @override
  Future<List<Lote>> obtenerActivos(String tenantId) async {
    final filas = await (_db.select(_db.lotes)
          ..where((t) =>
              t.tenantId.equals(tenantId) &
              t.eliminado.equals(false) &
              t.estado.equals('abierto')))
        .get();
    // Se cargan sin clasificaciones para listados livianos; usar
    // obtenerPorId() cuando se necesite el detalle completo del agregado.
    return filas.map((f) => loteDesdeFila(f)).toList();
  }

  @override
  Future<List<Lote>> obtenerHistorial(String tenantId) async {
    final filas = await (_db.select(_db.lotes)
          ..where((t) =>
              t.tenantId.equals(tenantId) & t.eliminado.equals(false))
          ..orderBy([(t) => OrderingTerm.desc(t.fechaCosecha)]))
        .get();
    return filas.map((f) => loteDesdeFila(f)).toList();
  }

  @override
  Future<List<Lote>> obtenerPorSector(String sectorId) async {
    final filas = await (_db.select(_db.lotes)
          ..where((t) =>
              t.sectorId.equals(sectorId) & t.eliminado.equals(false))
          ..orderBy([(t) => OrderingTerm.desc(t.fechaCosecha)]))
        .get();
    return filas.map((f) => loteDesdeFila(f)).toList();
  }
}
