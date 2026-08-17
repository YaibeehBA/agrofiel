import 'package:supabase_flutter/supabase_flutter.dart';

/// Implementa la estrategia de la sección 
/// para catálogos (mutables, con UPDATE), Last-Write-Wins basado en
/// `version` — si el servidor ya tiene una versión igual o mayor a la que
/// el cliente intenta subir, el servidor gana y el cambio local se
/// descarta. Las tablas append-only (ventas, gastos, etc.) NUNCA pasan por
/// aquí porque no tienen UPDATE, solo INSERT con idempotencia por id.
class ResolvedorConflictosCatalogo {
  final SupabaseClient _client;
  ResolvedorConflictosCatalogo(this._client);

  static const _tablasCatalogo = {
    'sectores',
    'cultivos',
    'clasificaciones',
    'trabajadores',
    'actividades',
    'categorias_gasto',
    'clientes',
  };

  bool esCatalogo(String tabla) => _tablasCatalogo.contains(tabla);

  /// true → aplicar el update local. false → descartarlo (servidor gana).
  Future<bool> debeAplicarUpdate({
    required String tabla,
    required String id,
    required int versionLocal,
  }) async {
    final fila = await _client
        .from(tabla)
        .select('version')
        .eq('id', id)
        .maybeSingle();

    // Si el registro no existe remoto todavía, no hay conflicto posible —
    // no debería pasar en un UPDATE real (implica que el INSERT original
    // nunca llegó), pero se aplica igual por seguridad en vez de perder el
    // cambio silenciosamente.
    if (fila == null) return true;

    final versionRemota = fila['version'] as int;
    return versionLocal > versionRemota;
  }
}
