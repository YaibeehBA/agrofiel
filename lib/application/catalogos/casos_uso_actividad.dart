import 'package:uuid/uuid.dart';
import 'package:agrofield_app/domain/entities/catalogos.dart';
import 'package:agrofield_app/domain/repositories/repositorios_catalogo.dart';
import 'package:agrofield_app/domain/value_objects/sync_metadata.dart';
import 'package:agrofield_app/core/session/sesion_actual.dart';

const _uuid = Uuid();

class CrearActividadPersonalizada {
  final ActividadRepository _repo;
  final SesionActual _sesion;
  CrearActividadPersonalizada(this._repo, this._sesion);

  Future<Actividad> ejecutar({required String nombre}) async {
    final ahora = DateTime.now();
    final actividad = Actividad(
      sync: SyncMetadata(
        id: _uuid.v4(),
        tenantId: _sesion.tenantId,
        creadoEn: ahora,
        actualizadoEn: ahora,
        dispositivoId: _sesion.dispositivoId,
      ),
      nombre: nombre,
      esPersonalizada: true,
    );
    await _repo.crear(actividad);
    return actividad;
  }
}

class ActualizarActividad {
  final ActividadRepository _repo;
  ActualizarActividad(this._repo);

  Future<void> ejecutar(Actividad actividad) async {
    final actualizada = Actividad(
      sync: actividad.sync.marcarComoModificado(ahora: DateTime.now()),
      nombre: actividad.nombre,
      esPersonalizada: actividad.esPersonalizada,
      activo: actividad.activo,
    );
    await _repo.actualizar(actualizada);
  }
}

class EliminarActividad {
  final ActividadRepository _repo;
  EliminarActividad(this._repo);

  Future<void> ejecutar(String id) => _repo.eliminar(id);
}

class ConsultarActividadesActivas {
  final ActividadRepository _repo;
  final SesionActual _sesion;
  ConsultarActividadesActivas(this._repo, this._sesion);

  Future<List<Actividad>> ejecutar() => _repo.obtenerActivas(_sesion.tenantId);
}
