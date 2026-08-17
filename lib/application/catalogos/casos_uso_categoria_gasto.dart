import 'package:uuid/uuid.dart';
import 'package:agrofield_app/domain/entities/catalogos.dart';
import 'package:agrofield_app/domain/repositories/repositorios_catalogo.dart';
import 'package:agrofield_app/domain/value_objects/sync_metadata.dart';
import 'package:agrofield_app/core/session/sesion_actual.dart';

const _uuid = Uuid();

class CrearCategoriaGasto {
  final CategoriaGastoRepository _repo;
  final SesionActual _sesion;
  CrearCategoriaGasto(this._repo, this._sesion);

  Future<CategoriaGasto> ejecutar({required String nombre}) async {
    final ahora = DateTime.now();
    final categoria = CategoriaGasto(
      sync: SyncMetadata(
        id: _uuid.v4(),
        tenantId: _sesion.tenantId,
        creadoEn: ahora,
        actualizadoEn: ahora,
        dispositivoId: _sesion.dispositivoId,
      ),
      nombre: nombre,
    );
    await _repo.crear(categoria);
    return categoria;
  }
}

class ActualizarCategoriaGasto {
  final CategoriaGastoRepository _repo;
  ActualizarCategoriaGasto(this._repo);

  Future<void> ejecutar(CategoriaGasto categoria) async {
    final actualizada = CategoriaGasto(
      sync: categoria.sync.marcarComoModificado(ahora: DateTime.now()),
      nombre: categoria.nombre,
      activo: categoria.activo,
    );
    await _repo.actualizar(actualizada);
  }
}

class EliminarCategoriaGasto {
  final CategoriaGastoRepository _repo;
  EliminarCategoriaGasto(this._repo);

  Future<void> ejecutar(String id) => _repo.eliminar(id);
}

class ConsultarCategoriasGastoActivas {
  final CategoriaGastoRepository _repo;
  final SesionActual _sesion;
  ConsultarCategoriasGastoActivas(this._repo, this._sesion);

  Future<List<CategoriaGasto>> ejecutar() =>
      _repo.obtenerActivas(_sesion.tenantId);
}
