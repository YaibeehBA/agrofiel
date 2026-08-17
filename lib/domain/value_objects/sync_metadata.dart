/// Agrupa las columnas de sincronización que toda entidad transaccional o de
/// catálogo lleva . Se embebe
/// como campo `sync` en cada entidad en vez de repetir 8 campos sueltos en
/// cada clase.
class SyncMetadata {
  final String id;
  final String tenantId;
  final DateTime creadoEn;
  final DateTime actualizadoEn;
  final bool eliminado;
  final int version;
  final bool sincronizado;
  final String? dispositivoId;

  const SyncMetadata({
    required this.id,
    required this.tenantId,
    required this.creadoEn,
    required this.actualizadoEn,
    this.eliminado = false,
    this.version = 1,
    this.sincronizado = false,
    this.dispositivoId,
  });

  /// Nueva instancia con `version` incrementada y `sincronizado = false`,
  /// tal como exige toda edición local antes de reenviarse.
  SyncMetadata marcarComoModificado({required DateTime ahora}) {
    return SyncMetadata(
      id: id,
      tenantId: tenantId,
      creadoEn: creadoEn,
      actualizadoEn: ahora,
      eliminado: eliminado,
      version: version + 1,
      sincronizado: false,
      dispositivoId: dispositivoId,
    );
  }

  SyncMetadata marcarComoSincronizado() {
    return SyncMetadata(
      id: id,
      tenantId: tenantId,
      creadoEn: creadoEn,
      actualizadoEn: actualizadoEn,
      eliminado: eliminado,
      version: version,
      sincronizado: true,
      dispositivoId: dispositivoId,
    );
  }
}
