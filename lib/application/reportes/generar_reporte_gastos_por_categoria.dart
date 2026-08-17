import 'package:agrofield_app/domain/repositories/repositorios_transaccionales.dart';
import 'package:agrofield_app/domain/value_objects/dinero.dart';
import 'package:agrofield_app/core/session/sesion_actual.dart';

class TotalPorCategoria {
  final String categoriaId;
  final Dinero total;
  const TotalPorCategoria(this.categoriaId, this.total);
}

/// Gastos anulados se excluyen del total (regla ya aplicada por
/// `GastoRepositoryImpl`, que resuelve `estaAnulado` contra
/// `anulaciones_gasto` antes de devolver la lista).
class GenerarReporteGastosPorCategoria {
  final GastoRepository _repo;
  final SesionActual _sesion;
  GenerarReporteGastosPorCategoria(this._repo, this._sesion);

  Future<List<TotalPorCategoria>> ejecutar({
    required DateTime desde,
    required DateTime hasta,
  }) async {
    final gastos = await _repo.obtenerPorPeriodo(_sesion.tenantId, desde, hasta);
    final noAnulados = gastos.where((g) => !g.estaAnulado);

    final totales = <String, int>{};
    for (final g in noAnulados) {
      totales.update(
        g.categoriaId,
        (actual) => actual + g.monto.centavos,
        ifAbsent: () => g.monto.centavos,
      );
    }

    return totales.entries
        .map((e) => TotalPorCategoria(e.key, Dinero.desdeCentavos(e.value)))
        .toList();
  }
}
