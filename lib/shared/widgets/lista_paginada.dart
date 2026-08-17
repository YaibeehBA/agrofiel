import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import 'estados.dart';

/// Firma estándar que debe seguir CUALQUIER función de carga de página en
/// toda la app — mismo orden y nombres de parámetros en todos los
/// repositorios que soporten paginación (ver `obtenerRecientes` en
/// `MovimientoCajaRepository` como primer ejemplo). Mantener esta firma
/// consistente es lo que hace que este widget sirva para cualquier lista
/// sin adaptarlo cada vez.
typedef CargarPagina<T> = Future<List<T>> Function({
  required int limite,
  required int desplazamiento,
});

/// Lista paginada de "cargar más" — genérica sobre `T`, sin saber nada de
/// Ventas, Gastos, MovimientoCaja ni ninguna entidad concreta. Se usa así
/// en cualquier pantalla nueva:
///
/// ```dart
/// ListaPaginada<MovimientoCaja>(
///   cargarPagina: ({required limite, required desplazamiento}) =>
///       ref.read(consultarMovimientosCajaProvider)
///          .ejecutar(limite: limite, desplazamiento: desplazamiento),
///   itemBuilder: (context, m) => _FilaMovimiento(movimiento: m),
///   estadoVacio: (context) => const EstadoVacio(...),
/// )
/// ```
///
/// Diseñada para vivir DENTRO de un `ListView`/`SingleChildScrollView`
/// externo (se renderiza como `Column`, no como su propio scroll) — es el
/// patrón que ya usan las pantallas de esta app (una sola pantalla con
/// scroll, secciones apiladas adentro). Si una pantalla futura necesita la
/// lista paginada como ÚNICO contenido con su propio scroll, envolver en
/// un `ListView` normal y usar `physics: NeverScrollableScrollPhysics()` +
/// `shrinkWrap: true` en el padre, como ya se hace con `GridView` en
/// `InventarioCajasScreen`.
///
/// Para refrescar desde afuera (ej. tras registrar un ítem nuevo en otra
/// pantalla): cambiar la `key` que se le pasa al widget. Un cambio de key
/// fuerza a Flutter a recrear el estado desde cero, lo cual dispara la
/// primera carga de nuevo. Ver `InventarioCajasScreen._historialRefreshTick`
/// para el ejemplo de referencia.
class ListaPaginada<T> extends StatefulWidget {
  final CargarPagina<T> cargarPagina;
  final Widget Function(BuildContext context, T item) itemBuilder;
  final WidgetBuilder? estadoVacio;
  final int tamanoPagina;

  const ListaPaginada({
    super.key,
    required this.cargarPagina,
    required this.itemBuilder,
    this.estadoVacio,
    this.tamanoPagina = 30,
  });

  @override
  State<ListaPaginada<T>> createState() => _ListaPaginadaState<T>();
}

class _ListaPaginadaState<T> extends State<ListaPaginada<T>> {
  final List<T> _items = [];
  bool _cargando = false;
  bool _hayMas = true;
  bool _errorEnCarga = false;

  @override
  void initState() {
    super.initState();
    _cargarSiguientePagina();
  }

  Future<void> _cargarSiguientePagina() async {
    if (_cargando || !_hayMas) return;
    setState(() {
      _cargando = true;
      _errorEnCarga = false;
    });
    try {
      final pagina = await widget.cargarPagina(
        limite: widget.tamanoPagina,
        desplazamiento: _items.length,
      );
      if (!mounted) return;
      setState(() {
        _items.addAll(pagina);
        _hayMas = pagina.length == widget.tamanoPagina;
        _cargando = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _errorEnCarga = true;
        _cargando = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_items.isEmpty && _cargando) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: AppSpacing.xl),
        child: CargandoIndicador(),
      );
    }

    if (_items.isEmpty && _errorEnCarga) {
      return EstadoError(
        descripcion: 'No se pudo cargar la lista.',
        onReintentar: _cargarSiguientePagina,
      );
    }

    if (_items.isEmpty) {
      return widget.estadoVacio?.call(context) ?? const SizedBox.shrink();
    }

    return Column(
      children: [
        for (final item in _items) widget.itemBuilder(context, item),
        const SizedBox(height: AppSpacing.sm),
        if (_errorEnCarga)
          Center(
            child: OutlinedButton(
              onPressed: _cargarSiguientePagina,
              child: const Text('Reintentar'),
            ),
          )
        else if (_hayMas)
          Center(
            child: _cargando
                ? const Padding(
                    padding: EdgeInsets.all(AppSpacing.md),
                    child: SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: AppColors.primario),
                    ),
                  )
                : TextButton(
                    onPressed: _cargarSiguientePagina,
                    child: const Text('Cargar más'),
                  ),
          ),
      ],
    );
  }
}
