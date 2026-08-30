import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:agrofield_app/domain/entities/catalogos.dart';
import '../../core/theme/app_theme.dart';
import '../../core/di/providers.dart';
import '../../data/remote/supabase_client_provider.dart';
import '../../shared/widgets/estados.dart';
import '../shell/main_shell.dart';
import '../sectores/sectores_providers.dart';

const _meses = [
  'enero', 'febrero', 'marzo', 'abril', 'mayo', 'junio',
  'julio', 'agosto', 'septiembre', 'octubre', 'noviembre', 'diciembre',
];

String _formatearMesAnio(DateTime fecha) =>
    '${_meses[fecha.month - 1]} ${fecha.year}';

/// Todo en una sola pantalla (decisión explícita) — a diferencia de
/// RecuperarPasswordScreen/NuevaPasswordScreen (que sí necesitan ser
/// pantallas separadas porque involucran el flujo de correo + deep link),
/// aquí el usuario ya está autenticado, así que cambiar contraseña o el
/// nombre del negocio son solo diálogos simples sobre la misma pantalla.
///
/// Fondo: el mismo `scaffoldBackgroundColor` que el resto de la app (sin
/// panel de color detrás del header) — el verde vive únicamente en el
/// ícono del avatar, igual que en cualquier otro círculo de ícono de la
/// app (`_IconoCuadrado`).
class ConfiguracionScreen extends ConsumerWidget {
  const ConfiguracionScreen({super.key});

  Future<void> _abrirDialogoCambiarPassword(BuildContext context) async {
    final actualizada = await showDialog<bool>(
      context: context,
      builder: (context) => const _DialogoCambiarPassword(),
    );
    if (actualizada == true && context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Contraseña actualizada')));
    }
  }

  Future<void> _abrirDialogoEditarNombre(
    BuildContext context,
    WidgetRef ref,
    PerfilNegocio perfilActual,
  ) async {
    final actualizado = await showDialog<bool>(
      context: context,
      builder: (context) =>
          _DialogoEditarNombreNegocio(perfilActual: perfilActual),
    );
    if (actualizado == true) {
      ref.invalidate(perfilNegocioActualProvider);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Nombre del negocio actualizado')),
        );
      }
    }
  }

  Future<bool> _confirmarReactivacion(
    BuildContext context,
    String nombreSector,
  ) async {
    final confirmado = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: const Text('Reactivar invernadero'),
        content: Text(
          '¿Quieres que "$nombreSector" vuelva a aparecer en tu lista de invernaderos?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Reactivar'),
          ),
        ],
      ),
    );
    return confirmado ?? false;
  }

  Future<void> _reactivarSector(
    BuildContext context,
    WidgetRef ref,
    String sectorId,
    String nombreSector,
  ) async {
    final confirmado = await _confirmarReactivacion(context, nombreSector);
    if (!confirmado) return;

    try {
      await ref.read(reactivarSectorProvider).ejecutar(sectorId);
      ref.invalidate(sectoresEliminadosProvider);
      ref.invalidate(sectoresActivosProvider);
      if (context.mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('"$nombreSector" reactivado')));
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text('No se pudo reactivar el invernadero.')),
        );
      }
    }
  }

  /// Hoja inferior con la lista completa de invernaderos eliminados — se
  /// abre al tocar la fila "Invernaderos eliminados" del menú principal,
  /// para no sobrecargar esa lista con contenido variable.
  void _abrirHojaEliminados(BuildContext context, WidgetRef ref) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg)),
      ),
      builder: (sheetContext) {
        return Consumer(
          builder: (context, ref, _) {
            final eliminadosAsync = ref.watch(sectoresEliminadosProvider);
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Invernaderos eliminados',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Flexible(
                      child: eliminadosAsync.when(
                        loading: () => const Padding(
                          padding: EdgeInsets.all(AppSpacing.lg),
                          child: CargandoIndicador(),
                        ),
                        error: (_, _) => EstadoError(
                          descripcion:
                              'No se pudieron cargar los invernaderos eliminados.',
                          onReintentar: () =>
                              ref.invalidate(sectoresEliminadosProvider),
                        ),
                        data: (sectores) {
                          if (sectores.isEmpty) {
                            return const EstadoVacio(
                              icono: CupertinoIcons.archivebox,
                              titulo: 'Nada por aquí',
                              descripcion:
                                  'No tienes invernaderos eliminados en este momento.',
                            );
                          }
                          return ListView.separated(
                            shrinkWrap: true,
                            itemCount: sectores.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: AppSpacing.sm),
                            itemBuilder: (context, i) {
                              final sector = sectores[i];
                              return Card(
                                margin: EdgeInsets.zero,
                                child: ListTile(
                                  leading: const _IconoCuadrado(
                                    icono: CupertinoIcons.square_stack_3d_up_slash,
                                    color: AppColors.textoSecundario,
                                  ),
                                  title: Text(sector.nombre),
                                  trailing: TextButton(
                                    style: TextButton.styleFrom(
                                      foregroundColor: AppColors.primario,
                                    ),
                                    onPressed: () => _reactivarSector(
                                      context,
                                      ref,
                                      sector.sync.id,
                                      sector.nombre,
                                    ),
                                    child: const Text('Reactivar'),
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final eliminadosAsync = ref.watch(sectoresEliminadosProvider);
    final perfilAsync = ref.watch(perfilNegocioActualProvider);
    final correo = supabaseClient.auth.currentUser?.email;
    final cantidadEliminados = eliminadosAsync.asData?.value.length ?? 0;

    return Scaffold(
      appBar: AppBar(title: const Text('Configuración')),
      body: RefreshIndicator(
        color: AppColors.primario,
        backgroundColor: AppColors.surface,
        onRefresh: () async {
          ref.invalidate(perfilNegocioActualProvider);
          ref.invalidate(sectoresEliminadosProvider);
        },
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.md),
          children: [
            _HeaderPerfil(perfilAsync: perfilAsync, correo: correo),
            const SizedBox(height: AppSpacing.xl),
            Card(
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  perfilAsync.maybeWhen(
                    data: (perfil) => perfil == null
                        ? const SizedBox.shrink()
                        : ListTile(
                            leading: const _IconoCuadrado(
                              icono: CupertinoIcons.building_2_fill,
                              color: AppColors.textoPrimario,
                            ),
                            title: const Text('Perfil del negocio'),
                            subtitle: const Text('Editar nombre'),
                            trailing: const Icon(
                              CupertinoIcons.chevron_right,
                              size: 16,
                              color: AppColors.textoSecundario,
                            ),
                            onTap: () => _abrirDialogoEditarNombre(
                              context,
                              ref,
                              perfil,
                            ),
                          ),
                    orElse: () => const SizedBox.shrink(),
                  ),
                  const Divider(height: 1, indent: 68),
                  ListTile(
                    leading: const _IconoCuadrado(
                      icono: CupertinoIcons.lock_rotation,
                      color: AppColors.textoPrimario,
                    ),
                    title: const Text('Cambiar contraseña'),
                    trailing: const Icon(
                      CupertinoIcons.chevron_right,
                      size: 16,
                      color: AppColors.textoPrimario,
                    ),
                    onTap: () => _abrirDialogoCambiarPassword(context),
                  ),
                  const Divider(height: 1, indent: 68),
                  ListTile(
                    leading: const _IconoCuadrado(
                      icono: CupertinoIcons.archivebox,
                      color: AppColors.textoPrimario,
                    ),
                    title: const Text('Invernaderos eliminados'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (cantidadEliminados > 0) ...[
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.sm,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.acentoContenedor,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              '$cantidadEliminados',
                              style: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(
                                    color: AppColors.acento,
                                    letterSpacing: 0,
                                  ),
                            ),
                          ),
                          const SizedBox(width: AppSpacing.sm),
                        ],
                        const Icon(
                          CupertinoIcons.chevron_right,
                          size: 16,
                          color: AppColors.textoSecundario,
                        ),
                      ],
                    ),
                    onTap: () => _abrirHojaEliminados(context, ref),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xxl),
            Center(
              child: OutlinedButton.icon(
                onPressed: () => cerrarSesion(context),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.error,
                  side: const BorderSide(color: AppColors.error),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(999),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.xl,
                    vertical: AppSpacing.md,
                  ),
                ),
                icon: const Icon(CupertinoIcons.square_arrow_right, size: 18),
                label: const Text('Cerrar sesión'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Ícono en cuadrado redondeado — mismo lenguaje visual del menú.
class _IconoCuadrado extends StatelessWidget {
  final IconData icono;
  final Color color;
  const _IconoCuadrado({required this.icono, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(AppRadius.sm),
      ),
      child: Icon(icono, size: 19, color: color),
    );
  }
}

/// Header de perfil — sin panel de color de fondo (el fondo es el mismo
/// `scaffoldBackgroundColor` del resto de la pantalla). Solo el avatar
/// lleva el verde de marca, con el mismo anillo `surfaceElevada` que usa
/// cualquier otro ícono circular de la app.
class _HeaderPerfil extends StatelessWidget {
  final AsyncValue<PerfilNegocio?> perfilAsync;
  final String? correo;

  const _HeaderPerfil({required this.perfilAsync, required this.correo});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(
                color: AppColors.surfaceElevada,
                shape: BoxShape.circle,
              ),
              child: ClipOval(
                child: Image.asset(
                  'assets/icon/icon.png',
                  width: 84,
                  height: 84,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    width: 84,
                    height: 84,
                    color: AppColors.primarioContenedor,
                    child: const Icon(
                      CupertinoIcons.building_2_fill,
                      color: AppColors.primario,
                      size: 34,
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 2,
              right: 2,
              child: Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  color: AppColors.exito,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.background, width: 2),
                ),
                child: const Icon(
                  CupertinoIcons.checkmark_alt,
                  size: 12,
                  color: AppColors.background,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        perfilAsync.when(
          loading: () => const SizedBox(
            height: 20,
            width: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
          error: (_, _) => Text(
            'No se pudo cargar el perfil',
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(color: AppColors.textoSecundario),
          ),
          data: (perfil) => Column(
            children: [
              Text(
                perfil?.nombreNegocio ?? '—',
                style: Theme.of(context).textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 2),
              Text(
                correo ?? 'Sin correo',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textoSecundario,
                    ),
              ),
              if (perfil != null) ...[
                const SizedBox(height: 2),
                Text(
                  'Miembro desde ${_formatearMesAnio(perfil.creadoEn)}',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppColors.textoDeshabilitado,
                        letterSpacing: 0,
                      ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

/// `StatefulWidget` propio (no `StatefulBuilder` con controllers externos)
/// a propósito: `dispose()` de un `State` lo llama Flutter en el momento
/// exacto en que el widget sale del árbol, DESPUÉS de que termine la
/// animación de cierre del diálogo. Con controllers creados afuera y
/// dispose() manual justo tras el `await showDialog(...)`, los
/// `TextField` seguían vivos durante esa animación de salida y quedaban
/// usando un controller ya liberado — "TextEditingController was used
/// after being disposed".
class _DialogoCambiarPassword extends StatefulWidget {
  const _DialogoCambiarPassword();

  @override
  State<_DialogoCambiarPassword> createState() =>
      _DialogoCambiarPasswordState();
}

class _DialogoCambiarPasswordState extends State<_DialogoCambiarPassword> {
  final _controladorNueva = TextEditingController();
  final _controladorConfirmar = TextEditingController();
  String? _error;
  bool _guardando = false;

  @override
  void dispose() {
    _controladorNueva.dispose();
    _controladorConfirmar.dispose();
    super.dispose();
  }

  Future<void> _guardar() async {
    if (_controladorNueva.text.length < 6) {
      setState(() => _error = 'Mínimo 6 caracteres');
      return;
    }
    if (_controladorNueva.text != _controladorConfirmar.text) {
      setState(() => _error = 'Las contraseñas no coinciden');
      return;
    }
    setState(() {
      _guardando = true;
      _error = null;
    });
    try {
      await supabaseClient.auth.updateUser(
        UserAttributes(password: _controladorNueva.text),
      );
      if (mounted) {
        Navigator.pop(context, true);
      }
    } on AuthException catch (e) {
      if (mounted) {
        setState(() {
          _guardando = false;
          _error = e.message;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _guardando = false;
          _error = 'No se pudo actualizar. Intenta de nuevo.';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.surface,
      title: const Text('Cambiar contraseña'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _controladorNueva,
            autofocus: true,
            obscureText: true,
            decoration: const InputDecoration(hintText: 'Nueva contraseña'),
          ),
          const SizedBox(height: AppSpacing.sm),
          TextField(
            controller: _controladorConfirmar,
            obscureText: true,
            decoration: const InputDecoration(
              hintText: 'Confirma la contraseña',
            ),
          ),
          if (_error != null) ...[
            const SizedBox(height: AppSpacing.sm),
            Text(_error!, style: const TextStyle(color: AppColors.error)),
          ],
        ],
      ),
      actions: [
        TextButton(
          onPressed: _guardando ? null : () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        TextButton(
          onPressed: _guardando ? null : _guardar,
          child: _guardando
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Text('Guardar'),
        ),
      ],
    );
  }
}

/// Igual que `_DialogoCambiarPassword` en el manejo de controllers, pero
/// `ConsumerStatefulWidget` porque necesita `ref` para llamar al caso de
/// uso y no re-lee el perfil por su cuenta: recibe `perfilActual` ya
/// resuelto desde la pantalla, así preserva `creadoEn` sin otra consulta.
class _DialogoEditarNombreNegocio extends ConsumerStatefulWidget {
  final PerfilNegocio perfilActual;
  const _DialogoEditarNombreNegocio({required this.perfilActual});

  @override
  ConsumerState<_DialogoEditarNombreNegocio> createState() =>
      _DialogoEditarNombreNegocioState();
}

class _DialogoEditarNombreNegocioState
    extends ConsumerState<_DialogoEditarNombreNegocio> {
  late final TextEditingController _controlador;
  String? _error;
  bool _guardando = false;

  @override
  void initState() {
    super.initState();
    _controlador =
        TextEditingController(text: widget.perfilActual.nombreNegocio);
  }

  @override
  void dispose() {
    _controlador.dispose();
    super.dispose();
  }

  Future<void> _guardar() async {
    final nuevoNombre = _controlador.text.trim();
    if (nuevoNombre.isEmpty) {
      setState(() => _error = 'El nombre no puede estar vacío');
      return;
    }
    setState(() {
      _guardando = true;
      _error = null;
    });
    try {
      await ref.read(actualizarPerfilNegocioProvider).ejecutar(
            perfilActual: widget.perfilActual,
            nuevoNombreNegocio: nuevoNombre,
          );
      if (mounted) {
        Navigator.pop(context, true);
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _guardando = false;
          _error = 'No se pudo actualizar. Intenta de nuevo.';
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.surface,
      title: const Text('Nombre del negocio'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _controlador,
            autofocus: true,
            decoration: const InputDecoration(hintText: 'Nombre del negocio'),
          ),
          if (_error != null) ...[
            const SizedBox(height: AppSpacing.sm),
            Text(_error!, style: const TextStyle(color: AppColors.error)),
          ],
        ],
      ),
      actions: [
        TextButton(
          onPressed: _guardando ? null : () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        TextButton(
          onPressed: _guardando ? null : _guardar,
          child: _guardando
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Text('Guardar'),
        ),
      ],
    );
  }
}