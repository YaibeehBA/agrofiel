import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:agrofield_app/domain/entities/catalogos.dart';
import 'package:agrofield_app/domain/entities/gasto.dart';
import 'package:agrofield_app/domain/entities/pago_mano_obra.dart';
import '../../core/di/providers.dart';

final categoriasGastoActivasProvider =
    FutureProvider.autoDispose<List<CategoriaGasto>>((ref) {
  return ref.watch(consultarCategoriasGastoActivasProvider).ejecutar();
});

final trabajadoresActivosProvider =
    FutureProvider.autoDispose<List<Trabajador>>((ref) {
  return ref.watch(consultarTrabajadoresActivosProvider).ejecutar();
});

final actividadesActivasProvider =
    FutureProvider.autoDispose<List<Actividad>>((ref) {
  return ref.watch(consultarActividadesActivasProvider).ejecutar();
});

final gastosPorLoteProvider =
    FutureProvider.family.autoDispose<List<Gasto>, String>((ref, loteId) {
  return ref.watch(consultarGastosPorLoteProvider).ejecutar(loteId);
});

final gastosPorSectorProvider =
    FutureProvider.family.autoDispose<List<Gasto>, String>((ref, sectorId) {
  return ref.watch(consultarGastosPorSectorProvider).ejecutar(sectorId);
});

final pagosPorLoteProvider = FutureProvider.family
    .autoDispose<List<PagoManoObra>, String>((ref, loteId) {
  return ref.watch(consultarPagosPorLoteProvider).ejecutar(loteId);
});

final pagosPorSectorProvider = FutureProvider.family
    .autoDispose<List<PagoManoObra>, String>((ref, sectorId) {
  return ref.watch(consultarPagosPorSectorProvider).ejecutar(sectorId);
});
