import 'package:agrofield_app/domain/entities/lote.dart';
import 'package:agrofield_app/domain/repositories/repositorios_transaccionales.dart';
import 'package:agrofield_app/core/session/sesion_actual.dart';

class ConsultarLotesActivos {
  final LoteRepository _repo;
  final SesionActual _sesion;
  ConsultarLotesActivos(this._repo, this._sesion);

  Future<List<Lote>> ejecutar() => _repo.obtenerActivos(_sesion.tenantId);
}

class ConsultarHistorialLotes {
  final LoteRepository _repo;
  final SesionActual _sesion;
  ConsultarHistorialLotes(this._repo, this._sesion);

  Future<List<Lote>> ejecutar() => _repo.obtenerHistorial(_sesion.tenantId);
}
