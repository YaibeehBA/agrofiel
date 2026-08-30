import 'package:agrofield_app/domain/entities/lote.dart';
import 'package:agrofield_app/domain/entities/ajuste_cosecha.dart';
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

/// Historial de correcciones aplicadas a la cosecha de un lote — usado
/// tanto por AjustarCosechaScreen (para calcular la cantidad real actual
/// antes de mostrar el formulario) como, potencialmente, por un futuro
/// listado de "historial de ajustes" en el detalle del lote.
class ConsultarAjustesCosecha {
  final AjusteCosechaRepository _repo;
  ConsultarAjustesCosecha(this._repo);

  Future<List<AjusteCosecha>> ejecutar(String loteId) =>
      _repo.obtenerPorLote(loteId);
}
