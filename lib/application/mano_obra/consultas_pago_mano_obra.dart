import 'package:agrofield_app/domain/entities/pago_mano_obra.dart';
import 'package:agrofield_app/domain/repositories/repositorios_transaccionales.dart';

class ConsultarPagosPorTrabajador {
  final PagoManoObraRepository _repo;
  ConsultarPagosPorTrabajador(this._repo);

  Future<List<PagoManoObra>> ejecutar(String trabajadorId) =>
      _repo.obtenerPorTrabajador(trabajadorId);
}

class ConsultarPagosPorLote {
  final PagoManoObraRepository _repo;
  ConsultarPagosPorLote(this._repo);

  Future<List<PagoManoObra>> ejecutar(String loteId) =>
      _repo.obtenerPorLote(loteId);
}

class ConsultarPagosPorSector {
  final PagoManoObraRepository _repo;
  ConsultarPagosPorSector(this._repo);

  Future<List<PagoManoObra>> ejecutar(String sectorId) =>
      _repo.obtenerPorSector(sectorId);
}
