/// Permite que un caso de uso  ejecute escrituras de más de un
/// repositorio como una sola operación atómica, sin que `application` sepa
/// que por debajo es una transacción Drift — solo `data`  conoce ese
/// detalle. Resuelve el riesgo documentado en `RegistrarCosecha`: si el
/// segundo repositorio falla, la transacción completa revierte, incluyendo
/// lo que el primero ya había escrito (y su outbox correspondiente).
abstract interface class TransactionRunner {
  Future<T> ejecutarEnTransaccion<T>(Future<T> Function() accion);
}
