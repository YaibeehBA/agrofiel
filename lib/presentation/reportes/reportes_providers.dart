import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:agrofield_app/application/reportes/generar_reporte_rentabilidad_periodo.dart';
import 'package:agrofield_app/application/reportes/generar_reporte_gastos_por_categoria.dart';
import '../../core/di/providers.dart';

/// El rango de fechas como record `(DateTime, DateTime)` — los records de
/// Dart 3 comparan por valor automáticamente, así que sirven directo como
/// parámetro de un `.family` sin necesitar una clase Equatable aparte.
typedef RangoFechas = (DateTime desde, DateTime hasta);

final rentabilidadPeriodoProvider = FutureProvider.family
    .autoDispose<RentabilidadPeriodo, RangoFechas>((ref, rango) {
  return ref
      .watch(generarReporteRentabilidadPeriodoProvider)
      .ejecutar(desde: rango.$1, hasta: rango.$2);
});

final gastosPorCategoriaPeriodoProvider = FutureProvider.family
    .autoDispose<List<TotalPorCategoria>, RangoFechas>((ref, rango) {
  return ref
      .watch(generarReporteGastosPorCategoriaProvider)
      .ejecutar(desde: rango.$1, hasta: rango.$2);
});
