import '../value_objects/sync_metadata.dart';
import '../value_objects/dinero.dart';

/// `sectorId`/`loteId` opcionales, no excluyentes (decisión confirmada):
/// - sectorId: gasto aplicado a un invernadero antes de que exista un lote.
/// - loteId: gasto aplicado a un lote ya cosechado.
/// - ambos null: gasto general del negocio.
/// Append-only real: `anulado` se calcula consultando la tabla separada
/// `anulaciones_gasto`  nunca se hace UPDATE de esta fila.
class Gasto {
  final SyncMetadata sync;
  final String categoriaId;
  final String? sectorId;
  final String? loteId;
  final String? descripcion;
  final Dinero monto;
  final DateTime fecha;
  final bool anulado;

  const Gasto({
    required this.sync,
    required this.categoriaId,
    this.sectorId,
    this.loteId,
    this.descripcion,
    required this.monto,
    required this.fecha,
    this.anulado = false,
  });

  bool get estaAnulado => anulado;
}

/// Registro de anulación de un gasto — fila independiente, nunca modifica
/// el gasto original.
class AnulacionGasto {
  final SyncMetadata sync;
  final String gastoId;
  final String? motivo;
  final DateTime fecha;

  const AnulacionGasto({
    required this.sync,
    required this.gastoId,
    this.motivo,
    required this.fecha,
  });
}
