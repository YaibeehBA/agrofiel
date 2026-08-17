import '../value_objects/sync_metadata.dart';
import '../value_objects/enums.dart';
import '../value_objects/cantidad_cajas.dart';

/// Aggregate Root. Agrupa las clasificaciones cosechadas en `clasificaciones`
/// — no se manipulan sueltas desde fuera del agregado.
class Lote {
  final SyncMetadata sync;
  final String cultivoId;
  final String sectorId;
  final DateTime fechaCosecha;
  final EstadoLote estado;
  final CantidadCajas cajasCosechadasTotal;
  final List<LoteClasificacion> clasificaciones;

  const Lote({
    required this.sync,
    required this.cultivoId,
    required this.sectorId,
    required this.fechaCosecha,
    required this.estado,
    required this.cajasCosechadasTotal,
    this.clasificaciones = const [],
  });

  Lote copyWith({
    SyncMetadata? sync,
    EstadoLote? estado,
    List<LoteClasificacion>? clasificaciones,
  }) {
    return Lote(
      sync: sync ?? this.sync,
      cultivoId: cultivoId,
      sectorId: sectorId,
      fechaCosecha: fechaCosecha,
      estado: estado ?? this.estado,
      cajasCosechadasTotal: cajasCosechadasTotal,
      clasificaciones: clasificaciones ?? this.clasificaciones,
    );
  }
}

class LoteClasificacion {
  final SyncMetadata sync;
  final String loteId;
  final String clasificacionId;
  final CantidadCajas cantidadCajas;

  const LoteClasificacion({
    required this.sync,
    required this.loteId,
    required this.clasificacionId,
    required this.cantidadCajas,
  });
}
