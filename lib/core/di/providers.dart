import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:agrofield_app/domain/entities/catalogos.dart';

import '../../data/local/database.dart';
import '../../data/remote/supabase_client_provider.dart';
import '../../data/remote/supabase_remote_writer.dart';
import '../../data/repositories_impl/perfil_negocio_repository_impl.dart';
import '../../data/repositories_impl/sector_repository_impl.dart';
import '../../data/repositories_impl/cultivo_repository_impl.dart';
import '../../data/repositories_impl/clasificacion_repository_impl.dart';
import '../../data/repositories_impl/cliente_repository_impl.dart';
import '../../data/repositories_impl/categoria_gasto_repository_impl.dart';
import '../../data/repositories_impl/trabajador_repository_impl.dart';
import '../../data/repositories_impl/actividad_repository_impl.dart';
import '../../data/repositories_impl/lote_repository_impl.dart';
import '../../data/repositories_impl/venta_repository_impl.dart';
import '../../data/repositories_impl/merma_repository_impl.dart';
import '../../data/repositories_impl/movimiento_caja_repository_impl.dart';
import '../../data/repositories_impl/compra_cajas_repository_impl.dart';
import '../../data/repositories_impl/abono_compra_cajas_repository_impl.dart';
import '../../data/repositories_impl/ajuste_cosecha_repository_impl.dart';
import '../../data/repositories_impl/gasto_repository_impl.dart';
import '../../data/repositories_impl/pago_mano_obra_repository_impl.dart';
import '../../data/repositories_impl/drift_transaction_runner.dart';
import '../../domain/repositories/repositorios_catalogo.dart';
import '../../domain/repositories/perfil_negocio_repository.dart';
import '../../domain/repositories/repositorios_transaccionales.dart';
import '../../domain/repositories/transaction_runner.dart';
import '../../sync/engine/resolvedor_conflictos_catalogo.dart';
import '../../sync/engine/sync_engine.dart';
import '../../sync/pull/pull_service.dart';
import '../../sync/connectivity/connectivity_sync_trigger.dart';
import '../../application/auth/registrar_perfil_negocio.dart';
import '../../application/auth/resolver_perfil_negocio.dart';
import '../../application/auth/actualizar_perfil_negocio.dart';
import '../../application/catalogos/casos_uso_sector.dart';
import '../../application/catalogos/casos_uso_cultivo.dart';
import '../../application/catalogos/casos_uso_clasificacion.dart';
import '../../application/catalogos/casos_uso_cliente.dart';
import '../../application/catalogos/casos_uso_categoria_gasto.dart';
import '../../application/catalogos/casos_uso_trabajador.dart';
import '../../application/catalogos/casos_uso_actividad.dart';
import '../../application/catalogos/sembrar_clasificaciones_estandar.dart';
import '../../application/lotes/registrar_cosecha.dart';
import '../../application/lotes/cerrar_lote.dart';
import '../../application/lotes/consultas_lote.dart';
import '../../application/lotes/ajustar_cosecha.dart';
import '../../application/ventas/anular_venta.dart';
import '../../application/ventas/registrar_venta.dart';
import '../../application/mermas/registrar_merma.dart';
import '../../application/inventario_cajas/casos_uso_inventario_cajas.dart';
import '../../application/inventario_cajas/casos_uso_abono_compra_cajas.dart';
import '../../application/gastos/registrar_gasto.dart';
import '../../application/gastos/anular_gasto.dart';
import '../../application/gastos/consultas_gasto.dart';
import '../../application/mano_obra/registrar_pago_mano_obra.dart';
import '../../application/mano_obra/anular_pago_mano_obra.dart';
import '../../application/mano_obra/consultas_pago_mano_obra.dart';
import '../../application/reportes/generar_reporte_resumen_sector.dart';
import '../../application/reportes/generar_reporte_rentabilidad_lote.dart';
import '../../application/reportes/generar_reporte_rentabilidad_periodo.dart';
import '../../application/reportes/generar_reporte_gastos_por_categoria.dart';
import '../session/sesion_actual.dart';
import '../session/sesion_actual_fake.dart';

/// -------------------------------------------------------------------
/// NOTA PARA QUIEN SIGA AGREGANDO PROVIDERS: este archivo crece pantalla
/// por pantalla, no de una sola vez — cada caso de uso nuevo que consuma
/// una pantalla nueva agrega su provider aquí, siguiendo exactamente el
/// mismo patrón de los que ya existen. No hay generación de código
/// (riverpod_generator) para mantener esto legible sin build_runner extra.
/// -------------------------------------------------------------------

// ============================================================
// Infraestructura base
// ============================================================

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final supabaseRemoteWriterProvider = Provider<SupabaseRemoteWriter>((ref) {
  return SupabaseRemoteWriter(supabaseClient);
});

final transactionRunnerProvider = Provider<TransactionRunner>((ref) {
  return DriftTransactionRunner(ref.watch(appDatabaseProvider));
});

final sesionActualProvider = Provider<SesionActual>((ref) {
  return const SesionActualFake();
});

/// Stream reactivo de estado de autenticación — `AuthGate` (presentation)
/// lo observa para decidir si muestra `LoginScreen` o `MainShell`. El
/// valor real de `sesionActualProvider` (`SesionActualSupabase`, no el
/// Fake de arriba) se inyecta como OVERRIDE en `main.dart`.
final authStateChangesProvider = StreamProvider<AuthState>((ref) {
  return supabaseClient.auth.onAuthStateChange;
});

final perfilNegocioRepositoryProvider = Provider<PerfilNegocioRepository>((ref) {
  return PerfilNegocioRepositoryImpl(ref.watch(appDatabaseProvider), supabaseClient);
});

final registrarPerfilNegocioProvider = Provider<RegistrarPerfilNegocio>((ref) {
  return RegistrarPerfilNegocio(
      ref.watch(perfilNegocioRepositoryProvider), ref.watch(sesionActualProvider));
});

final resolverPerfilNegocioProvider = Provider<ResolverPerfilNegocio>((ref) {
  return ResolverPerfilNegocio(
      ref.watch(perfilNegocioRepositoryProvider), ref.watch(sesionActualProvider));
});
final actualizarPerfilNegocioProvider = Provider<ActualizarPerfilNegocio>((ref) {
  return ActualizarPerfilNegocio(ref.watch(perfilNegocioRepositoryProvider));
});
final perfilNegocioActualProvider =
    FutureProvider.autoDispose<PerfilNegocio?>((ref) {
  return ref.watch(resolverPerfilNegocioProvider).ejecutar();
});

// ============================================================
// Motor de sincronización
// ============================================================

final resolvedorConflictosProvider =
    Provider<ResolvedorConflictosCatalogo>((ref) {
  return ResolvedorConflictosCatalogo(supabaseClient);
});

final pullServiceProvider = Provider<PullService>((ref) {
  return PullService(
    ref.watch(appDatabaseProvider),
    ref.watch(supabaseRemoteWriterProvider),
    ref.watch(sesionActualProvider),
  );
});

final syncEngineProvider = Provider<SyncEngine>((ref) {
  return SyncEngine(
    ref.watch(appDatabaseProvider),
    ref.watch(supabaseRemoteWriterProvider),
    ref.watch(resolvedorConflictosProvider),
    supabaseClient,
    ref.watch(pullServiceProvider),
  );
});

final connectivitySyncTriggerProvider = Provider<ConnectivitySyncTrigger>((ref) {
  final trigger = ConnectivitySyncTrigger(ref.watch(syncEngineProvider));
  trigger.iniciar();
  ref.onDispose(trigger.detener);
  return trigger;
});

// ============================================================
// Repositorios
// ============================================================

final sectorRepositoryProvider = Provider<SectorRepository>((ref) {
  return SectorRepositoryImpl(ref.watch(appDatabaseProvider));
});

final cultivoRepositoryProvider = Provider<CultivoRepository>((ref) {
  return CultivoRepositoryImpl(ref.watch(appDatabaseProvider));
});

final clasificacionRepositoryProvider = Provider<ClasificacionRepository>((ref) {
  return ClasificacionRepositoryImpl(ref.watch(appDatabaseProvider));
});

final clienteRepositoryProvider = Provider<ClienteRepository>((ref) {
  return ClienteRepositoryImpl(ref.watch(appDatabaseProvider));
});

final categoriaGastoRepositoryProvider = Provider<CategoriaGastoRepository>((ref) {
  return CategoriaGastoRepositoryImpl(ref.watch(appDatabaseProvider));
});

final trabajadorRepositoryProvider = Provider<TrabajadorRepository>((ref) {
  return TrabajadorRepositoryImpl(ref.watch(appDatabaseProvider));
});

final actividadRepositoryProvider = Provider<ActividadRepository>((ref) {
  return ActividadRepositoryImpl(ref.watch(appDatabaseProvider));
});

final loteRepositoryProvider = Provider<LoteRepository>((ref) {
  return LoteRepositoryImpl(ref.watch(appDatabaseProvider));
});

final ventaRepositoryProvider = Provider<VentaRepository>((ref) {
  return VentaRepositoryImpl(ref.watch(appDatabaseProvider));
});

final mermaRepositoryProvider = Provider<MermaRepository>((ref) {
  return MermaRepositoryImpl(ref.watch(appDatabaseProvider));
});

final movimientoCajaRepositoryProvider =
    Provider<MovimientoCajaRepository>((ref) {
  return MovimientoCajaRepositoryImpl(ref.watch(appDatabaseProvider));
});

final gastoRepositoryProvider = Provider<GastoRepository>((ref) {
  return GastoRepositoryImpl(ref.watch(appDatabaseProvider));
});

final pagoManoObraRepositoryProvider = Provider<PagoManoObraRepository>((ref) {
  return PagoManoObraRepositoryImpl(ref.watch(appDatabaseProvider));
});

/// Nuevo — ledger de correcciones a la cosecha ya registrada.
final ajusteCosechaRepositoryProvider =
    Provider<AjusteCosechaRepository>((ref) {
  return AjusteCosechaRepositoryImpl(ref.watch(appDatabaseProvider));
});

// ============================================================
// Casos de uso — Sector (catálogo)
// ============================================================

final crearSectorProvider = Provider<CrearSector>((ref) {
  return CrearSector(
      ref.watch(sectorRepositoryProvider), ref.watch(sesionActualProvider));
});

final actualizarSectorProvider = Provider<ActualizarSector>((ref) {
  return ActualizarSector(ref.watch(sectorRepositoryProvider));
});

final eliminarSectorProvider = Provider<EliminarSector>((ref) {
  return EliminarSector(ref.watch(sectorRepositoryProvider));
});

final reactivarSectorProvider = Provider<ReactivarSector>((ref) {
  return ReactivarSector(ref.watch(sectorRepositoryProvider));
});

final consultarSectoresActivosProvider =
    Provider<ConsultarSectoresActivos>((ref) {
  return ConsultarSectoresActivos(
      ref.watch(sectorRepositoryProvider), ref.watch(sesionActualProvider));
});

final consultarSectoresEliminadosProvider =
    Provider<ConsultarSectoresEliminados>((ref) {
  return ConsultarSectoresEliminados(
      ref.watch(sectorRepositoryProvider), ref.watch(sesionActualProvider));
});

// ============================================================
// Casos de uso — Cultivo y Clasificación (catálogos usados al cosechar)
// ============================================================

final crearCultivoProvider = Provider<CrearCultivo>((ref) {
  return CrearCultivo(
      ref.watch(cultivoRepositoryProvider), ref.watch(sesionActualProvider));
});

final consultarCultivosActivosProvider =
    Provider<ConsultarCultivosActivos>((ref) {
  return ConsultarCultivosActivos(
      ref.watch(cultivoRepositoryProvider), ref.watch(sesionActualProvider));
});

final crearClasificacionPersonalizadaProvider =
    Provider<CrearClasificacionPersonalizada>((ref) {
  return CrearClasificacionPersonalizada(
      ref.watch(clasificacionRepositoryProvider),
      ref.watch(sesionActualProvider));
});

final consultarClasificacionesActivasProvider =
    Provider<ConsultarClasificacionesActivas>((ref) {
  return ConsultarClasificacionesActivas(
      ref.watch(clasificacionRepositoryProvider),
      ref.watch(sesionActualProvider));
});

final consultarClasificacionesParaSectorProvider =
    Provider<ConsultarClasificacionesParaSector>((ref) {
  return ConsultarClasificacionesParaSector(
      ref.watch(clasificacionRepositoryProvider),
      ref.watch(sesionActualProvider));
});

final sembrarClasificacionesEstandarProvider =
    Provider<SembrarClasificacionesEstandar>((ref) {
  return SembrarClasificacionesEstandar(
      ref.watch(clasificacionRepositoryProvider),
      ref.watch(sesionActualProvider));
});

// ============================================================
// Casos de uso — Lotes
// ============================================================

final registrarCosechaProvider = Provider<RegistrarCosecha>((ref) {
  return RegistrarCosecha(
    ref.watch(loteRepositoryProvider),
    ref.watch(movimientoCajaRepositoryProvider),
    ref.watch(transactionRunnerProvider),
    ref.watch(sesionActualProvider),
  );
});

final cerrarLoteProvider = Provider<CerrarLote>((ref) {
  return CerrarLote(
    ref.watch(loteRepositoryProvider),
    ref.watch(ventaRepositoryProvider),
    ref.watch(mermaRepositoryProvider),
    ref.watch(ajusteCosechaRepositoryProvider),
  );
});

/// Nuevo — corrección de cosecha ya registrada, sin editar el original.
final ajustarCosechaProvider = Provider<AjustarCosecha>((ref) {
  return AjustarCosecha(
    ref.watch(ajusteCosechaRepositoryProvider),
    ref.watch(loteRepositoryProvider),
    ref.watch(ventaRepositoryProvider),
    ref.watch(mermaRepositoryProvider),
    ref.watch(movimientoCajaRepositoryProvider),
    ref.watch(transactionRunnerProvider),
    ref.watch(sesionActualProvider),
  );
});

final consultarAjustesCosechaProvider =
    Provider<ConsultarAjustesCosecha>((ref) {
  return ConsultarAjustesCosecha(ref.watch(ajusteCosechaRepositoryProvider));
});

// ============================================================
// Casos de uso — Cliente (catálogo usado al vender)
// ============================================================

final crearClienteProvider = Provider<CrearCliente>((ref) {
  return CrearCliente(
      ref.watch(clienteRepositoryProvider), ref.watch(sesionActualProvider));
});

final consultarClientesActivosProvider =
    Provider<ConsultarClientesActivos>((ref) {
  return ConsultarClientesActivos(
      ref.watch(clienteRepositoryProvider), ref.watch(sesionActualProvider));
});

// ============================================================
// Casos de uso — Ventas y Mermas
// ============================================================

final registrarVentaProvider = Provider<RegistrarVenta>((ref) {
  return RegistrarVenta(
    ref.watch(ventaRepositoryProvider),
    ref.watch(movimientoCajaRepositoryProvider),
    ref.watch(loteRepositoryProvider),
    ref.watch(mermaRepositoryProvider),
    ref.watch(ajusteCosechaRepositoryProvider),
    ref.watch(transactionRunnerProvider),
    ref.watch(sesionActualProvider),
  );
});

final registrarMermaProvider = Provider<RegistrarMerma>((ref) {
  return RegistrarMerma(
      ref.watch(mermaRepositoryProvider),
      ref.watch(movimientoCajaRepositoryProvider),
      ref.watch(loteRepositoryProvider),
      ref.watch(ventaRepositoryProvider),
      ref.watch(ajusteCosechaRepositoryProvider),
      ref.watch(transactionRunnerProvider),
      ref.watch(sesionActualProvider));
});

final anularVentaProvider = Provider<AnularVenta>((ref) {
  return AnularVenta(
      ref.watch(ventaRepositoryProvider),
      ref.watch(loteRepositoryProvider),
      ref.watch(sesionActualProvider));
});
// ============================================================
// Casos de uso — Inventario de cajas
// ============================================================

final compraCajasRepositoryProvider = Provider<CompraCajasRepository>((ref) {
  return CompraCajasRepositoryImpl(ref.watch(appDatabaseProvider));
});

final abonoCompraCajasRepositoryProvider =
    Provider<AbonoCompraCajasRepository>((ref) {
  return AbonoCompraCajasRepositoryImpl(ref.watch(appDatabaseProvider));
});

final registrarCompraCajasProvider = Provider<RegistrarCompraCajas>((ref) {
  return RegistrarCompraCajas(
    ref.watch(compraCajasRepositoryProvider),
    ref.watch(movimientoCajaRepositoryProvider),
    ref.watch(transactionRunnerProvider),
    ref.watch(sesionActualProvider),
  );
});

final registrarCajaDanadaProvider = Provider<RegistrarCajaDanada>((ref) {
  return RegistrarCajaDanada(
      ref.watch(movimientoCajaRepositoryProvider), ref.watch(sesionActualProvider));
});

final consultarInventarioCajasProvider =
    Provider<ConsultarInventarioCajas>((ref) {
  return ConsultarInventarioCajas(
      ref.watch(movimientoCajaRepositoryProvider), ref.watch(sesionActualProvider));
});

final consultarMovimientosCajaProvider =
    Provider<ConsultarMovimientosCaja>((ref) {
  return ConsultarMovimientosCaja(
      ref.watch(movimientoCajaRepositoryProvider), ref.watch(sesionActualProvider));
});

final consultarComprasCajasProvider = Provider<ConsultarComprasCajas>((ref) {
  return ConsultarComprasCajas(
      ref.watch(compraCajasRepositoryProvider), ref.watch(sesionActualProvider));
});

final registrarAbonoCompraCajasProvider =
    Provider<RegistrarAbonoCompraCajas>((ref) {
  return RegistrarAbonoCompraCajas(
    ref.watch(abonoCompraCajasRepositoryProvider),
    ref.watch(compraCajasRepositoryProvider),
    ref.watch(sesionActualProvider),
  );
});

final consultarSaldoCompraCajasProvider =
    Provider<ConsultarSaldoCompraCajas>((ref) {
  return ConsultarSaldoCompraCajas(
    ref.watch(compraCajasRepositoryProvider),
    ref.watch(abonoCompraCajasRepositoryProvider),
  );
});

// ============================================================
// Casos de uso — Categoría de Gasto, Trabajador, Actividad
// (catálogos usados al registrar gastos y mano de obra)
// ============================================================

final crearCategoriaGastoProvider = Provider<CrearCategoriaGasto>((ref) {
  return CrearCategoriaGasto(
      ref.watch(categoriaGastoRepositoryProvider), ref.watch(sesionActualProvider));
});

final consultarCategoriasGastoActivasProvider =
    Provider<ConsultarCategoriasGastoActivas>((ref) {
  return ConsultarCategoriasGastoActivas(
      ref.watch(categoriaGastoRepositoryProvider), ref.watch(sesionActualProvider));
});

final crearTrabajadorProvider = Provider<CrearTrabajador>((ref) {
  return CrearTrabajador(
      ref.watch(trabajadorRepositoryProvider), ref.watch(sesionActualProvider));
});

final consultarTrabajadoresActivosProvider =
    Provider<ConsultarTrabajadoresActivos>((ref) {
  return ConsultarTrabajadoresActivos(
      ref.watch(trabajadorRepositoryProvider), ref.watch(sesionActualProvider));
});

final crearActividadPersonalizadaProvider =
    Provider<CrearActividadPersonalizada>((ref) {
  return CrearActividadPersonalizada(
      ref.watch(actividadRepositoryProvider), ref.watch(sesionActualProvider));
});

final consultarActividadesActivasProvider =
    Provider<ConsultarActividadesActivas>((ref) {
  return ConsultarActividadesActivas(
      ref.watch(actividadRepositoryProvider), ref.watch(sesionActualProvider));
});

// ============================================================
// Casos de uso — Gastos
// ============================================================

final registrarGastoProvider = Provider<RegistrarGasto>((ref) {
  return RegistrarGasto(
      ref.watch(gastoRepositoryProvider), ref.watch(sesionActualProvider));
});

final anularGastoProvider = Provider<AnularGasto>((ref) {
  return AnularGasto(
      ref.watch(gastoRepositoryProvider),
      ref.watch(loteRepositoryProvider),
      ref.watch(sesionActualProvider));
});

final consultarGastosPorLoteProvider = Provider<ConsultarGastosPorLote>((ref) {
  return ConsultarGastosPorLote(ref.watch(gastoRepositoryProvider));
});

final consultarGastosPorSectorProvider =
    Provider<ConsultarGastosPorSector>((ref) {
  return ConsultarGastosPorSector(ref.watch(gastoRepositoryProvider));
});

// ============================================================
// Casos de uso — Mano de obra
// ============================================================

final registrarPagoManoObraProvider = Provider<RegistrarPagoManoObra>((ref) {
  return RegistrarPagoManoObra(
      ref.watch(pagoManoObraRepositoryProvider), ref.watch(sesionActualProvider));
});

final anularPagoManoObraProvider = Provider<AnularPagoManoObra>((ref) {
  return AnularPagoManoObra(
      ref.watch(pagoManoObraRepositoryProvider),
      ref.watch(loteRepositoryProvider),
      ref.watch(sesionActualProvider));
});

final consultarPagosPorLoteProvider = Provider<ConsultarPagosPorLote>((ref) {
  return ConsultarPagosPorLote(ref.watch(pagoManoObraRepositoryProvider));
});

final consultarPagosPorSectorProvider =
    Provider<ConsultarPagosPorSector>((ref) {
  return ConsultarPagosPorSector(ref.watch(pagoManoObraRepositoryProvider));
});

final consultarPagosPorTrabajadorProvider =
    Provider<ConsultarPagosPorTrabajador>((ref) {
  return ConsultarPagosPorTrabajador(ref.watch(pagoManoObraRepositoryProvider));
});

// ============================================================
// Casos de uso — Reportes
// ============================================================

final generarReporteResumenSectorProvider =
    Provider<GenerarReporteResumenSector>((ref) {
  return GenerarReporteResumenSector(
    ref.watch(loteRepositoryProvider),
    ref.watch(ventaRepositoryProvider),
    ref.watch(gastoRepositoryProvider),
    ref.watch(pagoManoObraRepositoryProvider),
    ref.watch(mermaRepositoryProvider),
  );
});

final generarReporteRentabilidadLoteProvider =
    Provider<GenerarReporteRentabilidadLote>((ref) {
  return GenerarReporteRentabilidadLote(
    ref.watch(loteRepositoryProvider),
    ref.watch(ventaRepositoryProvider),
    ref.watch(gastoRepositoryProvider),
    ref.watch(pagoManoObraRepositoryProvider),
    ref.watch(mermaRepositoryProvider),
  );
});

final generarReporteRentabilidadPeriodoProvider =
    Provider<GenerarReporteRentabilidadPeriodo>((ref) {
  return GenerarReporteRentabilidadPeriodo(
    ref.watch(loteRepositoryProvider),
    ref.watch(ventaRepositoryProvider),
    ref.watch(gastoRepositoryProvider),
    ref.watch(pagoManoObraRepositoryProvider),
    ref.watch(mermaRepositoryProvider),
    ref.watch(sesionActualProvider),
  );
});

final generarReporteGastosPorCategoriaProvider =
    Provider<GenerarReporteGastosPorCategoria>((ref) {
  return GenerarReporteGastosPorCategoria(
    ref.watch(gastoRepositoryProvider),
    ref.watch(sesionActualProvider),
  );
});