import '../entities/catalogos.dart';

/// CRUD simple con soft delete (campo `eliminado` en SyncMetadata).
/// Ningún `delete()` físico — coherente con la regla de borrado lógico.

abstract interface class SectorRepository {
  Future<void> crear(Sector sector);
  Future<void> actualizar(Sector sector);
  Future<void> eliminar(String id);
  Future<List<Sector>> obtenerActivos(String tenantId);

  /// Sectores eliminados (`eliminado = true`) — para la pantalla de
  /// Configuración, donde el usuario puede reactivarlos.
  Future<List<Sector>> obtenerEliminados(String tenantId);

  /// Inverso exacto de `eliminar()` — vuelve a poner `eliminado = false`.
  Future<void> reactivar(String id);
}

abstract interface class CultivoRepository {
  Future<void> crear(Cultivo cultivo);
  Future<void> actualizar(Cultivo cultivo);
  Future<void> eliminar(String id);
  Future<List<Cultivo>> obtenerActivos(String tenantId);
}

abstract interface class ClasificacionRepository {
  Future<void> crear(Clasificacion clasificacion);
  Future<void> actualizar(Clasificacion clasificacion);
  Future<void> eliminar(String id);
  Future<List<Clasificacion>> obtenerActivas(String tenantId);

  /// Estándar (sectorId == null) + personalizadas de ESE sector únicamente
  /// — no trae personalizadas de otros invernaderos (decisión confirmada).
  Future<List<Clasificacion>> obtenerActivasParaSector(
      String tenantId, String sectorId);
}

abstract interface class TrabajadorRepository {
  Future<void> crear(Trabajador trabajador);
  Future<void> actualizar(Trabajador trabajador);
  Future<void> eliminar(String id);
  Future<List<Trabajador>> obtenerActivos(String tenantId);
}

abstract interface class ActividadRepository {
  Future<void> crear(Actividad actividad);
  Future<void> actualizar(Actividad actividad);
  Future<void> eliminar(String id);
  Future<List<Actividad>> obtenerActivas(String tenantId);
}

abstract interface class CategoriaGastoRepository {
  Future<void> crear(CategoriaGasto categoria);
  Future<void> actualizar(CategoriaGasto categoria);
  Future<void> eliminar(String id);
  Future<List<CategoriaGasto>> obtenerActivas(String tenantId);
}

abstract interface class ClienteRepository {
  Future<void> crear(Cliente cliente);
  Future<void> actualizar(Cliente cliente);
  Future<void> eliminar(String id);
  Future<List<Cliente>> obtenerActivos(String tenantId);
}
