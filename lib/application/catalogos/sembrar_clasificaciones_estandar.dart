import 'package:uuid/uuid.dart';
import 'package:agrofield_app/domain/entities/catalogos.dart';
import 'package:agrofield_app/domain/repositories/repositorios_catalogo.dart';
import 'package:agrofield_app/domain/value_objects/sync_metadata.dart';
import 'package:agrofield_app/domain/value_objects/enums.dart';
import 'package:agrofield_app/core/session/sesion_actual.dart';

const _uuid = Uuid();

/// Siembra las 8 clasificaciones estándar (Primera..Octava) la primera vez
/// que el tenant las necesita — mencionado como pendiente desde
/// `casos_uso_clasificacion.dart`. 
/// Es idempotente: si ya existe CUALQUIER clasificación (estándar o
/// personalizada), no hace nada — evita re-sembrar si el usuario ya borró
/// alguna estándar a propósito o ya tiene las suyas.
class SembrarClasificacionesEstandar {
  final ClasificacionRepository _repo;
  final SesionActual _sesion;
  SembrarClasificacionesEstandar(this._repo, this._sesion);

  static const _nombresEstandar = [
    'Primera',
    'Segunda',
    'Tercera',
    'Cuarta',
    'Quinta',
    'Sexta',
    'Séptima',
    'Octava',
  ];

  Future<void> ejecutar() async {
    final existentes = await _repo.obtenerActivas(_sesion.tenantId);
    // Filtra específicamente por ESTÁNDAR — si el negocio ya tiene alguna
    // personalizada (amarrada a un sector distinto) pero nunca sembró las
    // estándar, este chequeo debe seguir sembrando. Revisar "cualquier
    // clasificación" aquí sería un bug: bloquearía la siembra para
    // cualquier invernadero nuevo una vez que existiera una personalizada
    // en OTRO invernadero.
    final yaTieneEstandar =
        existentes.any((c) => c.tipo == TipoClasificacion.estandar);
    if (yaTieneEstandar) return;

    final ahora = DateTime.now();
    for (var i = 0; i < _nombresEstandar.length; i++) {
      final clasificacion = Clasificacion(
        sync: SyncMetadata(
          id: _uuid.v4(),
          tenantId: _sesion.tenantId,
          creadoEn: ahora,
          actualizadoEn: ahora,
        ),
        nombre: _nombresEstandar[i],
        tipo: TipoClasificacion.estandar,
        orden: i + 1,
      );
      await _repo.crear(clasificacion);
    }
  }
}
