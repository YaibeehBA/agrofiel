import 'package:drift/drift.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:agrofield_app/domain/entities/catalogos.dart';
import 'package:agrofield_app/domain/repositories/perfil_negocio_repository.dart';

import '../local/database.dart';

/// A diferencia de todo lo demás en `data/repositories_impl`, este
/// repositorio NO usa el outbox — `perfiles_negocio` no tiene columnas de
/// sync (ver entidad), así que escribe directo a Supabase y espeja en
/// local en la misma llamada, sin pasar por `SyncEngine`.
class PerfilNegocioRepositoryImpl implements PerfilNegocioRepository {
  final AppDatabase _db;
  final SupabaseClient _client;
  PerfilNegocioRepositoryImpl(this._db, this._client);

  /// `crear()` y `actualizar()` son, en la práctica, el mismo upsert —
  /// se comparte la implementación para no duplicar el mapeo a
  /// Supabase/Drift. Se mantienen como dos métodos separados en la
  /// interfaz porque expresan intenciones distintas para quien llama.
  Future<void> _guardar(PerfilNegocio perfil) async {
    await _client.from('perfiles_negocio').upsert({
      'id': perfil.id,
      'nombre_negocio': perfil.nombreNegocio,
      'creado_en': perfil.creadoEn.toIso8601String(),
      'actualizado_en': perfil.actualizadoEn.toIso8601String(),
    });

    await _db.into(_db.perfilesNegocio).insertOnConflictUpdate(
          PerfilesNegocioCompanion.insert(
            id: perfil.id,
            nombreNegocio: perfil.nombreNegocio,
            creadoEn: Value(perfil.creadoEn),
            actualizadoEn: Value(perfil.actualizadoEn),
          ),
        );
  }

  @override
  Future<void> crear(PerfilNegocio perfil) => _guardar(perfil);

  @override
  Future<void> actualizar(PerfilNegocio perfil) => _guardar(perfil);

  @override
  Future<PerfilNegocio?> obtenerLocal(String id) async {
    final fila = await (_db.select(_db.perfilesNegocio)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
    if (fila == null) return null;
    return PerfilNegocio(
      id: fila.id,
      nombreNegocio: fila.nombreNegocio,
      creadoEn: fila.creadoEn,
      actualizadoEn: fila.actualizadoEn,
    );
  }

  @override
  Future<PerfilNegocio?> obtenerRemoto(String id) async {
    final fila = await _client
        .from('perfiles_negocio')
        .select()
        .eq('id', id)
        .maybeSingle();
    if (fila == null) return null;

    final perfil = PerfilNegocio(
      id: fila['id'] as String,
      nombreNegocio: fila['nombre_negocio'] as String,
      creadoEn: DateTime.parse(fila['creado_en'] as String),
      actualizadoEn: DateTime.parse(fila['actualizado_en'] as String),
    );

    // Espeja en local para no tener que ir a red cada vez.
    await _db.into(_db.perfilesNegocio).insertOnConflictUpdate(
          PerfilesNegocioCompanion.insert(
            id: perfil.id,
            nombreNegocio: perfil.nombreNegocio,
            creadoEn: Value(perfil.creadoEn),
            actualizadoEn: Value(perfil.actualizadoEn),
          ),
        );

    return perfil;
  }
}