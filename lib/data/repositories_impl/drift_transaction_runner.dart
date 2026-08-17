import 'package:agrofield_app/domain/repositories/transaction_runner.dart';

import '../local/database.dart';

/// Drift permite transacciones anidadas: si `_db.transaction()` se llama
/// dentro de otra transacción ya abierta, se une a ella en vez de crear una
/// nueva. Por eso esto funciona correctamente aunque cada repositorio siga
/// abriendo su propia `_db.transaction()` internamente — la
/// transacción externa que abre este runner es la que realmente manda.
class DriftTransactionRunner implements TransactionRunner {
  final AppDatabase _db;
  DriftTransactionRunner(this._db);

  @override
  Future<T> ejecutarEnTransaccion<T>(Future<T> Function() accion) =>
      _db.transaction(accion);
}
