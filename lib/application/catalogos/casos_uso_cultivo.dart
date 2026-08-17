import 'package:uuid/uuid.dart';
import 'package:agrofield_app/domain/entities/catalogos.dart';
import 'package:agrofield_app/domain/repositories/repositorios_catalogo.dart';
import 'package:agrofield_app/domain/value_objects/sync_metadata.dart';
import 'package:agrofield_app/core/session/sesion_actual.dart';

const _uuid = Uuid();

class CrearCultivo {
  final CultivoRepository _repo;
  final SesionActual _sesion;
  CrearCultivo(this._repo, this._sesion);

  Future<Cultivo> ejecutar({required String nombre}) async {
    final ahora = DateTime.now();
    final cultivo = Cultivo(
      sync: SyncMetadata(
        id: _uuid.v4(),
        tenantId: _sesion.tenantId,
        creadoEn: ahora,
        actualizadoEn: ahora,
        dispositivoId: _sesion.dispositivoId,
      ),
      nombre: nombre,
    );
    await _repo.crear(cultivo);
    return cultivo;
  }
}

class ActualizarCultivo {
  final CultivoRepository _repo;
  ActualizarCultivo(this._repo);

  Future<void> ejecutar(Cultivo cultivo) async {
    final actualizado = Cultivo(
      sync: cultivo.sync.marcarComoModificado(ahora: DateTime.now()),
      nombre: cultivo.nombre,
      activo: cultivo.activo,
    );
    await _repo.actualizar(actualizado);
  }
}

class EliminarCultivo {
  final CultivoRepository _repo;
  EliminarCultivo(this._repo);

  Future<void> ejecutar(String id) => _repo.eliminar(id);
}

class ConsultarCultivosActivos {
  final CultivoRepository _repo;
  final SesionActual _sesion;
  ConsultarCultivosActivos(this._repo, this._sesion);

  Future<List<Cultivo>> ejecutar() => _repo.obtenerActivos(_sesion.tenantId);
}
