import 'package:uuid/uuid.dart';
import 'package:agrofield_app/domain/entities/catalogos.dart';
import 'package:agrofield_app/domain/repositories/repositorios_catalogo.dart';
import 'package:agrofield_app/domain/value_objects/sync_metadata.dart';
import 'package:agrofield_app/core/session/sesion_actual.dart';

const _uuid = Uuid();

class CrearCliente {
  final ClienteRepository _repo;
  final SesionActual _sesion;
  CrearCliente(this._repo, this._sesion);

  Future<Cliente> ejecutar({
    required String nombre,
    String? contacto,
  }) async {
    final ahora = DateTime.now();
    final cliente = Cliente(
      sync: SyncMetadata(
        id: _uuid.v4(),
        tenantId: _sesion.tenantId,
        creadoEn: ahora,
        actualizadoEn: ahora,
        dispositivoId: _sesion.dispositivoId,
      ),
      nombre: nombre,
      contacto: contacto,
    );
    await _repo.crear(cliente);
    return cliente;
  }
}

class ActualizarCliente {
  final ClienteRepository _repo;
  ActualizarCliente(this._repo);

  Future<void> ejecutar(Cliente cliente) async {
    final actualizado = Cliente(
      sync: cliente.sync.marcarComoModificado(ahora: DateTime.now()),
      nombre: cliente.nombre,
      contacto: cliente.contacto,
      activo: cliente.activo,
    );
    await _repo.actualizar(actualizado);
  }
}

class EliminarCliente {
  final ClienteRepository _repo;
  EliminarCliente(this._repo);

  Future<void> ejecutar(String id) => _repo.eliminar(id);
}

class ConsultarClientesActivos {
  final ClienteRepository _repo;
  final SesionActual _sesion;
  ConsultarClientesActivos(this._repo, this._sesion);

  Future<List<Cliente>> ejecutar() => _repo.obtenerActivos(_sesion.tenantId);
}
