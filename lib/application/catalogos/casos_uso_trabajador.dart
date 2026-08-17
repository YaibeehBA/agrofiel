import 'package:uuid/uuid.dart';
import 'package:agrofield_app/domain/entities/catalogos.dart';
import 'package:agrofield_app/domain/repositories/repositorios_catalogo.dart';
import 'package:agrofield_app/domain/value_objects/sync_metadata.dart';
import 'package:agrofield_app/core/session/sesion_actual.dart';

const _uuid = Uuid();

class CrearTrabajador {
  final TrabajadorRepository _repo;
  final SesionActual _sesion;
  CrearTrabajador(this._repo, this._sesion);

  Future<Trabajador> ejecutar({
    required String nombre,
    String? identificacion,
    String? telefono,
  }) async {
    final ahora = DateTime.now();
    final trabajador = Trabajador(
      sync: SyncMetadata(
        id: _uuid.v4(),
        tenantId: _sesion.tenantId,
        creadoEn: ahora,
        actualizadoEn: ahora,
        dispositivoId: _sesion.dispositivoId,
      ),
      nombre: nombre,
      identificacion: identificacion,
      telefono: telefono,
    );
    await _repo.crear(trabajador);
    return trabajador;
  }
}

class ActualizarTrabajador {
  final TrabajadorRepository _repo;
  ActualizarTrabajador(this._repo);

  Future<void> ejecutar(Trabajador trabajador) async {
    final actualizado = Trabajador(
      sync: trabajador.sync.marcarComoModificado(ahora: DateTime.now()),
      nombre: trabajador.nombre,
      identificacion: trabajador.identificacion,
      telefono: trabajador.telefono,
      activo: trabajador.activo,
    );
    await _repo.actualizar(actualizado);
  }
}

class EliminarTrabajador {
  final TrabajadorRepository _repo;
  EliminarTrabajador(this._repo);

  Future<void> ejecutar(String id) => _repo.eliminar(id);
}

class ConsultarTrabajadoresActivos {
  final TrabajadorRepository _repo;
  final SesionActual _sesion;
  ConsultarTrabajadoresActivos(this._repo, this._sesion);

  Future<List<Trabajador>> ejecutar() =>
      _repo.obtenerActivos(_sesion.tenantId);
}
