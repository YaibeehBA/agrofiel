import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import '../engine/sync_engine.dart';

/// Dispara `SyncEngine.sincronizar()` automáticamente solo en la transición
/// de "sin red" a "con red" — no en cada evento de conectividad, para no
/// lanzar el motor repetidamente si la señal parpadea. También expone
/// `forzarSincronizacion()` para el botón manual de la UI .
class ConnectivitySyncTrigger {
  final SyncEngine _engine;
  final Connectivity _connectivity;
  StreamSubscription<List<ConnectivityResult>>? _subscripcion;
  bool _teniaConexion = true;

  ConnectivitySyncTrigger(this._engine, {Connectivity? connectivity})
      : _connectivity = connectivity ?? Connectivity();

  void iniciar() {
    _subscripcion = _connectivity.onConnectivityChanged.listen((resultados) {
      final tieneConexion =
          resultados.any((r) => r != ConnectivityResult.none);
      if (tieneConexion && !_teniaConexion) {
        _engine.sincronizar();
      }
      _teniaConexion = tieneConexion;
    });
  }

  void detener() => _subscripcion?.cancel();

  Future<void> forzarSincronizacion() => _engine.sincronizar(forzar: true);
}
