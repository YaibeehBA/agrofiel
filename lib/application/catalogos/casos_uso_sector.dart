import 'package:uuid/uuid.dart';
import 'package:agrofield_app/domain/entities/catalogos.dart';
import 'package:agrofield_app/domain/repositories/repositorios_catalogo.dart';
import 'package:agrofield_app/domain/value_objects/sync_metadata.dart';
import 'package:agrofield_app/core/session/sesion_actual.dart';

const _uuid = Uuid();

///  TODOS los catálogos (Cultivo, Clasificacion,
/// Trabajador, Actividad, CategoriaGasto, Cliente): 4 casos de uso —
/// Crear/Actualizar/Eliminar/ConsultarActivos — cada uno una clase con un
/// único método `ejecutar()`. `tenantId`/`dispositivoId` salen de
/// `SesionActual`, inyectada por constructor.
class CrearSector {
  final SectorRepository _repo;
  final SesionActual _sesion;
  CrearSector(this._repo, this._sesion);

  Future<Sector> ejecutar({required String nombre}) async {
    final ahora = DateTime.now();
    final sector = Sector(
      sync: SyncMetadata(
        id: _uuid.v4(),
        tenantId: _sesion.tenantId,
        creadoEn: ahora,
        actualizadoEn: ahora,
        dispositivoId: _sesion.dispositivoId,
      ),
      nombre: nombre,
    );
    await _repo.crear(sector);
    return sector;
  }
}

class ActualizarSector {
  final SectorRepository _repo;
  ActualizarSector(this._repo);

  Future<void> ejecutar(Sector sector) async {
    final actualizado = Sector(
      sync: sector.sync.marcarComoModificado(ahora: DateTime.now()),
      nombre: sector.nombre,
      activo: sector.activo,
    );
    await _repo.actualizar(actualizado);
  }
}

class EliminarSector {
  final SectorRepository _repo;
  EliminarSector(this._repo);

  Future<void> ejecutar(String id) => _repo.eliminar(id);
}

class ConsultarSectoresActivos {
  final SectorRepository _repo;
  final SesionActual _sesion;
  ConsultarSectoresActivos(this._repo, this._sesion);

  Future<List<Sector>> ejecutar() => _repo.obtenerActivos(_sesion.tenantId);
}
