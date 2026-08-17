import '../value_objects/sync_metadata.dart';
import '../value_objects/enums.dart';

class PerfilNegocio {
  final String id; // = tenant_id en todas las demás entidades
  final String nombreNegocio;
  final DateTime creadoEn;
  final DateTime actualizadoEn;

  const PerfilNegocio({
    required this.id,
    required this.nombreNegocio,
    required this.creadoEn,
    required this.actualizadoEn,
  });
}

class Sector {
  final SyncMetadata sync;
  final String nombre;
  final bool activo;

  const Sector({required this.sync, required this.nombre, this.activo = true});
}

class Cultivo {
  final SyncMetadata sync;
  final String nombre;
  final bool activo;

  const Cultivo({required this.sync, required this.nombre, this.activo = true});
}

/// sectorId: NULL para clasificaciones estándar (compartidas por todo el
/// negocio); para personalizadas, apunta al invernadero donde se crearon.
class Clasificacion {
  final SyncMetadata sync;
  final String nombre;
  final TipoClasificacion tipo;
  final String? sectorId;
  final int orden;
  final bool activo;

  const Clasificacion({
    required this.sync,
    required this.nombre,
    required this.tipo,
    this.sectorId,
    this.orden = 0,
    this.activo = true,
  });
}

class Trabajador {
  final SyncMetadata sync;
  final String nombre;
  final String? identificacion;
  final String? telefono;
  final bool activo;

  const Trabajador({
    required this.sync,
    required this.nombre,
    this.identificacion,
    this.telefono,
    this.activo = true,
  });
}

class Actividad {
  final SyncMetadata sync;
  final String nombre;
  final bool esPersonalizada;
  final bool activo;

  const Actividad({
    required this.sync,
    required this.nombre,
    this.esPersonalizada = false,
    this.activo = true,
  });
}

class CategoriaGasto {
  final SyncMetadata sync;
  final String nombre;
  final bool activo;

  const CategoriaGasto({
    required this.sync,
    required this.nombre,
    this.activo = true,
  });
}

class Cliente {
  final SyncMetadata sync;
  final String nombre;
  final String? contacto;
  final bool activo;

  const Cliente({
    required this.sync,
    required this.nombre,
    this.contacto,
    this.activo = true,
  });
}
