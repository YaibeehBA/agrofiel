import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:agrofield_app/domain/entities/lote.dart';
import 'package:agrofield_app/application/reportes/generar_reporte_resumen_sector.dart';
import '../../core/di/providers.dart';

/// FutureProvider simple (no Notifier con estado mutable) porque esta
/// pantalla es de solo lectura + un formulario de creación aparte — no hay
/// edición en línea que justifique un AsyncNotifier con estado propio.
/// `ref.invalidate(sectoresActivosProvider)` after crear/editar/eliminar es
/// suficiente para refrescar.
final sectoresActivosProvider = FutureProvider.autoDispose((ref) {
  return ref.watch(consultarSectoresActivosProvider).ejecutar();
});

/// Invernaderos eliminados — usado por `ConfiguracionScreen` para la
/// sección de reactivación.
final sectoresEliminadosProvider = FutureProvider.autoDispose((ref) {
  return ref.watch(consultarSectoresEliminadosProvider).ejecutar();
});

/// `.family` por sectorId — cada tarjeta de invernadero pide su propio
/// resumen de forma independiente, así una tarjeta lenta no bloquea el
/// resto de la lista.
final resumenSectorProvider =
    FutureProvider.family.autoDispose<ResumenSector, String>((ref, sectorId) {
  return ref.watch(generarReporteResumenSectorProvider).ejecutar(sectorId);
});

final lotesPorSectorProvider =
    FutureProvider.family.autoDispose<List<Lote>, String>((ref, sectorId) {
  return ref.watch(loteRepositoryProvider).obtenerPorSector(sectorId);
});
