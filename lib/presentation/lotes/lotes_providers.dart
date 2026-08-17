import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:agrofield_app/domain/entities/lote.dart';
import 'package:agrofield_app/domain/entities/venta.dart';
import 'package:agrofield_app/domain/entities/merma.dart';
import 'package:agrofield_app/domain/entities/catalogos.dart';
import 'package:agrofield_app/domain/services/calculadora_rentabilidad_lote.dart';
import '../../core/di/providers.dart';

final loteDetalleProvider =
    FutureProvider.family.autoDispose<Lote?, String>((ref, loteId) {
  return ref.watch(loteRepositoryProvider).obtenerPorId(loteId);
});

final ventasPorLoteProvider =
    FutureProvider.family.autoDispose<List<Venta>, String>((ref, loteId) {
  return ref.watch(ventaRepositoryProvider).obtenerPorLote(loteId);
});

final mermasPorLoteProvider =
    FutureProvider.family.autoDispose<List<Merma>, String>((ref, loteId) {
  return ref.watch(mermaRepositoryProvider).obtenerPorLote(loteId);
});

final rentabilidadLoteProvider = FutureProvider.family
    .autoDispose<RentabilidadLote, String>((ref, loteId) {
  return ref.watch(generarReporteRentabilidadLoteProvider).ejecutar(loteId);
});

final cultivosActivosProvider = FutureProvider.autoDispose<List<Cultivo>>((ref) {
  return ref.watch(consultarCultivosActivosProvider).ejecutar();
});

final clasificacionesActivasProvider = FutureProvider.family
    .autoDispose<List<Clasificacion>, String>((ref, sectorId) async {
  // Siembra las 8 clasificaciones estándar la primera vez (idempotente —
  // no hace nada si el negocio ya las tiene, sin importar en qué sector).
  // Evita que el usuario llegue a un formulario de cosecha sin ninguna
  // clasificación disponible.
  await ref.watch(sembrarClasificacionesEstandarProvider).ejecutar();
  return ref
      .watch(consultarClasificacionesParaSectorProvider)
      .ejecutar(sectorId);
});

final clientesActivosProvider = FutureProvider.autoDispose<List<Cliente>>((ref) {
  return ref.watch(consultarClientesActivosProvider).ejecutar();
});
