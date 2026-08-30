import 'package:uuid/uuid.dart';
import 'package:agrofield_app/domain/entities/catalogos.dart';
import 'package:agrofield_app/domain/repositories/repositorios_catalogo.dart';
import 'package:agrofield_app/domain/value_objects/sync_metadata.dart';
import 'package:agrofield_app/domain/value_objects/enums.dart';
import 'package:agrofield_app/core/session/sesion_actual.dart';

const _uuid = Uuid();

class CrearClasificacionPersonalizada {
  final ClasificacionRepository _repo;
  final SesionActual _sesion;
  CrearClasificacionPersonalizada(this._repo, this._sesion);

  /// El tipo siempre es `personalizada` aquí — las clasificaciones
  /// `estandar` (Primera..Octava) se siembran una sola vez, compartidas por
  /// todo el negocio (ver `SembrarClasificacionesEstandar`).
  ///
  /// `sectorId` es obligatorio y NO opcional (decisión confirmada): una
  /// clasificación personalizada queda amarrada al invernadero donde se
  /// crea y no aparece en los demás — a diferencia de las estándar, que sí
  /// son compartidas.
  ///
  /// `orden` se calcula automáticamente como el siguiente disponible
  /// (máximo existente + 1) entre las clasificaciones visibles para ese
  /// sector (estándar + personalizadas de ese sector) — así una nueva
  /// personalizada siempre aparece al final de la lista, nunca antes que
  /// las estándar.
  Future<Clasificacion> ejecutar({
    required String nombre,
    required String sectorId,
  }) async {
    final existentes =
        await _repo.obtenerActivasParaSector(_sesion.tenantId, sectorId);
    final ordenMaximo = existentes.isEmpty
        ? 0
        : existentes.map((c) => c.orden).reduce((a, b) => a > b ? a : b);

    final ahora = DateTime.now();
    final clasificacion = Clasificacion(
      sync: SyncMetadata(
        id: _uuid.v4(),
        tenantId: _sesion.tenantId,
        creadoEn: ahora,
        actualizadoEn: ahora,
        dispositivoId: _sesion.dispositivoId,
      ),
      nombre: nombre,
      tipo: TipoClasificacion.personalizada,
      sectorId: sectorId,
      orden: ordenMaximo + 1,
    );
    await _repo.crear(clasificacion);
    return clasificacion;
  }
}

class ActualizarClasificacion {
  final ClasificacionRepository _repo;
  ActualizarClasificacion(this._repo);

  Future<void> ejecutar(Clasificacion clasificacion) async {
    final actualizada = Clasificacion(
      sync: clasificacion.sync.marcarComoModificado(ahora: DateTime.now()),
      nombre: clasificacion.nombre,
      tipo: clasificacion.tipo,
      sectorId: clasificacion.sectorId,
      orden: clasificacion.orden,
      activo: clasificacion.activo,
    );
    await _repo.actualizar(actualizada);
  }
}

class EliminarClasificacion {
  final ClasificacionRepository _repo;
  EliminarClasificacion(this._repo);

  Future<void> ejecutar(String id) => _repo.eliminar(id);
}

class ConsultarClasificacionesActivas {
  final ClasificacionRepository _repo;
  final SesionActual _sesion;
  ConsultarClasificacionesActivas(this._repo, this._sesion);

  Future<List<Clasificacion>> ejecutar() =>
      _repo.obtenerActivas(_sesion.tenantId);
}

/// Estándar (compartidas) + personalizadas de ESE invernadero únicamente —
/// la que se usa en el formulario de "Registrar cosecha" (decisión
/// confirmada: personalizadas amarradas al sector).
class ConsultarClasificacionesParaSector {
  final ClasificacionRepository _repo;
  final SesionActual _sesion;
  ConsultarClasificacionesParaSector(this._repo, this._sesion);

  Future<List<Clasificacion>> ejecutar(String sectorId) =>
      _repo.obtenerActivasParaSector(_sesion.tenantId, sectorId);
}
