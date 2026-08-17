import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

const _clave = 'agrofield_dispositivo_id';
const _uuid = Uuid();

/// Genera un identificador de INSTALACIÓN (no de hardware) la primera vez
/// que la app corre en un equipo, y lo persiste en SharedPreferences.
/// Deliberadamente no uso `device_info_plus` ni similares: eso pide
/// permisos de plataforma adicionales y da un identificador de hardware
/// real, que es más de lo que este sistema necesita es solo distinguir el
/// mismo usuario en un equipo distinto para resolución de conflictos y
/// auditoría, no identificar el dispositivo físico de forma única e
/// inmutable. Si se reinstala la app, se genera un dispositivoId nuevo 
/// aceptable para este propósito. 

Future<String> obtenerOCrearDispositivoId() async {
  final prefs = await SharedPreferences.getInstance();
  final existente = prefs.getString(_clave);
  if (existente != null) return existente;

  final nuevo = _uuid.v4();
  await prefs.setString(_clave, nuevo);
  return nuevo;
}
