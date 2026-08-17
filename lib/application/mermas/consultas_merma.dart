import 'package:agrofield_app/domain/entities/merma.dart';
import 'package:agrofield_app/domain/repositories/repositorios_transaccionales.dart';

class ConsultarMermasPorLote {
  final MermaRepository _repo;
  ConsultarMermasPorLote(this._repo);

  Future<List<Merma>> ejecutar(String loteId) => _repo.obtenerPorLote(loteId);
}
