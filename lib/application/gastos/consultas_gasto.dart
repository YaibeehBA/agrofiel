import 'package:agrofield_app/domain/entities/gasto.dart';
import 'package:agrofield_app/domain/repositories/repositorios_transaccionales.dart';
import 'package:agrofield_app/core/session/sesion_actual.dart';

class ConsultarGastosPorPeriodo {
  final GastoRepository _repo;
  final SesionActual _sesion;
  ConsultarGastosPorPeriodo(this._repo, this._sesion);

  Future<List<Gasto>> ejecutar({required DateTime desde, required DateTime hasta}) =>
      _repo.obtenerPorPeriodo(_sesion.tenantId, desde, hasta);
}

class ConsultarGastosPorLote {
  final GastoRepository _repo;
  ConsultarGastosPorLote(this._repo);

  Future<List<Gasto>> ejecutar(String loteId) => _repo.obtenerPorLote(loteId);
}

class ConsultarGastosPorSector {
  final GastoRepository _repo;
  ConsultarGastosPorSector(this._repo);

  Future<List<Gasto>> ejecutar(String sectorId) =>
      _repo.obtenerPorSector(sectorId);
}
