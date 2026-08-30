// Cada enum incluye `.valorDb` y `fromValorDb()` para mapear exactamente
// contra los valores TEXT almacenados en Drift/Postgres.
//Esta conversión ocurre solo en los mappers de
// la capa data — el resto del dominio y la aplicación usan estos enums.

enum ModalidadPago {
  jornalCompleto('dia_completo'),
  medioJornal('medio_dia'),
  porHoras('por_horas'),
  porTarea('por_tarea');
 

  final String valorDb;
  const ModalidadPago(this.valorDb);

  static ModalidadPago fromValorDb(String valor) {
    return ModalidadPago.values.firstWhere(
      (e) => e.valorDb == valor,
      orElse: () => throw ArgumentError('ModalidadPago inválida: $valor'),
    );
  }
}

enum EstadoLote {
  abierto('abierto'),
  cerrado('cerrado');

  final String valorDb;
  const EstadoLote(this.valorDb);

  static EstadoLote fromValorDb(String valor) {
    return EstadoLote.values.firstWhere(
      (e) => e.valorDb == valor,
      orElse: () => throw ArgumentError('EstadoLote inválido: $valor'),
    );
  }
}

enum TipoClasificacion {
  estandar('estandar'),
  personalizada('personalizada');

  final String valorDb;
  const TipoClasificacion(this.valorDb);

  static TipoClasificacion fromValorDb(String valor) {
    return TipoClasificacion.values.firstWhere(
      (e) => e.valorDb == valor,
      orElse: () => throw ArgumentError('TipoClasificacion inválido: $valor'),
    );
  }
}

/// Reparación ELIMINADA por completo (decisión confirmada): las cajas son
/// de cartón, una dañada se descarta para siempre — no hay
/// `entra_reparacion`/`sale_reparacion`. No reabrir sin aprobación
/// explícita del usuario.
///
/// `ajusteCosechaAumento`/`ajusteCosechaDisminucion` (nuevos): reflejan en
/// el inventario físico de cajas una corrección posterior a la cosecha
/// (ver domain/entities/ajuste_cosecha.dart). Un aumento se comporta como
/// una salida adicional de cajas (mismo efecto que salidaCosecha); una
/// disminución se comporta como un retorno (mismo efecto que
/// retornoVenta/retornoMerma) — ver CalculadoraInventarioCajas.
enum TipoMovimientoCaja {
  entradaCompra('entrada_compra'),
  salidaCosecha('salida_cosecha'),
  retornoVenta('retorno_venta'),
  retornoMerma('retorno_merma'),
  danada('dañada'),
  ajusteCosechaAumento('ajuste_cosecha_aumento'),
  ajusteCosechaDisminucion('ajuste_cosecha_disminucion');

  final String valorDb;
  const TipoMovimientoCaja(this.valorDb);
  static TipoMovimientoCaja fromValorDb(String valor) {
    return TipoMovimientoCaja.values.firstWhere(
      (e) => e.valorDb == valor,
      orElse: () => throw ArgumentError('TipoMovimientoCaja inválido: $valor'),
    );
  }
}

/// Precio libre — el tipo es solo informativo, no fija un precio (decisión
/// confirmada).
enum TipoCajaCompra {
  nueva('nueva'),
  usada('usada');

  final String valorDb;
  const TipoCajaCompra(this.valorDb);
  static TipoCajaCompra fromValorDb(String valor) {
    return TipoCajaCompra.values.firstWhere(
      (e) => e.valorDb == valor,
      orElse: () => throw ArgumentError('TipoCajaCompra inválido: $valor'),
    );
  }
}
