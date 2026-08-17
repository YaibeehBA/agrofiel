import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:agrofield_app/domain/services/calculadora_inventario_cajas.dart';
import 'package:agrofield_app/domain/services/calculadora_saldo_compra_cajas.dart';
import '../../core/di/providers.dart';

final inventarioCajasProvider =
    FutureProvider.autoDispose<ResumenInventarioCajas>((ref) {
  return ref.watch(consultarInventarioCajasProvider).ejecutar();
});

final saldoCompraCajasProvider = FutureProvider.family
    .autoDispose<SaldoCompraCajas, String>((ref, compraCajasId) {
  return ref.watch(consultarSaldoCompraCajasProvider).ejecutar(compraCajasId);
});
