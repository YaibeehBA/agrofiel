import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:agrofield_app/domain/value_objects/enums.dart';
import 'package:agrofield_app/domain/services/calculadora_disponibilidad_lote.dart';
import 'package:agrofield_app/application/lotes/ajustar_cosecha.dart';
import '../../core/theme/app_theme.dart';
import '../../core/di/providers.dart';
import '../../shared/widgets/estados.dart';
import '../lotes/widgets/tarjeta_clasificacion_input.dart';
import '../lotes/widgets/modal_resumen_registro.dart';
import '../sectores/sectores_providers.dart';
import 'lotes_providers.dart';

/// Corrige la cantidad cosechada de una clasificación DESPUÉS de que el
/// lote ya fue registrado — nunca edita el original, agrega un
/// AjusteCosecha (ver domain/entities/ajuste_cosecha.dart y
/// application/lotes/ajustar_cosecha.dart). El usuario escribe la
/// cantidad REAL total (no la diferencia); esta pantalla calcula la
/// diferencia por dentro antes de enviarla al caso de uso.
class AjustarCosechaScreen extends ConsumerStatefulWidget {
  final String loteId;
  final String sectorId;
  const AjustarCosechaScreen({
    super.key,
    required this.loteId,
    required this.sectorId,
  });

  @override
  ConsumerState<AjustarCosechaScreen> createState() =>
      _AjustarCosechaScreenState();
}

class _FilaAjuste {
  final String clasificacionId;
  final int cantidadActual;
  final controladorNuevaCantidad = TextEditingController();
  _FilaAjuste({required this.clasificacionId, required this.cantidadActual});
}

class _AjustarCosechaScreenState extends ConsumerState<AjustarCosechaScreen> {
  DateTime _fecha = DateTime.now();
  final _controladorMotivo = TextEditingController();
  final List<_FilaAjuste> _filas = [];
  bool _filasInicializadas = false;
  Map<String, String> _nombresPorId = {};
  bool _guardando = false;
  String? _error;

  @override
  void dispose() {
    _controladorMotivo.dispose();
    for (final f in _filas) {
      f.controladorNuevaCantidad.dispose();
    }
    super.dispose();
  }

  Future<void> _elegirFecha() async {
    final elegida = await showDatePicker(
      context: context,
      initialDate: _fecha,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: Theme.of(context).colorScheme.copyWith(
            primary: AppColors.primario,
            surface: AppColors.surface,
          ),
        ),
        child: child!,
      ),
    );
    if (elegida != null) setState(() => _fecha = elegida);
  }

  Future<void> _guardar(
    Map<String, DisponibilidadClasificacion> disponibilidad,
  ) async {
    final cambios =
        <(String clasificacionId, int diferencia, int nuevaCantidad)>[];

    for (final f in _filas) {
      final texto = f.controladorNuevaCantidad.text.trim();
      if (texto.isEmpty) continue; // sin cambio para esta clasificación

      final nuevaCantidad = int.tryParse(texto);
      if (nuevaCantidad == null || nuevaCantidad < 0) {
        setState(
          () => _error =
              'La cantidad de "${_nombresPorId[f.clasificacionId] ?? 'esa clasificación'}" no es válida.',
        );
        return;
      }
      final diferencia = nuevaCantidad - f.cantidadActual;
      if (diferencia == 0) continue; // escribió lo mismo que ya había

      // Lo comprometido (vendido + merma) es lo que ya no está disponible.
      // No se puede ajustar la cosecha por debajo de lo ya comprometido.
      final disponible = disponibilidad[f.clasificacionId]?.disponibles ?? 0;
      final comprometido = f.cantidadActual - disponible;
      if (nuevaCantidad < comprometido) {
        setState(
          () => _error =
              'No puedes dejar "${_nombresPorId[f.clasificacionId] ?? 'esa clasificación'}" en $nuevaCantidad: ya hay $comprometido cajas vendidas o registradas como merma.',
        );
        return;
      }

      cambios.add((f.clasificacionId, diferencia, nuevaCantidad));
    }

    if (cambios.isEmpty) {
      setState(
        () => _error = 'Cambia la cantidad de al menos una clasificación',
      );
      return;
    }

    setState(() => _error = null);

    final confirmado = await ModalResumenRegistro.mostrar(
      context,
      titulo: 'Confirmar ajuste',
      nota:
          'Revisa cada cambio antes de aplicarlo. Esto no borra el registro original, agrega una corrección.',
      columnas: const [
        ColumnaResumen('Clasificación', flex: 5),
        ColumnaResumen('Nueva cant.', flex: 3, alineacion: TextAlign.center),
        ColumnaResumen('Diferencia', flex: 3, alineacion: TextAlign.right),
      ],
      filas: [
        for (final c in cambios)
          [
            Text(
              _nombresPorId[c.$1] ?? 'Clasificación',
              style: Theme.of(context).textTheme.bodyMedium,
              overflow: TextOverflow.ellipsis,
            ),
            Text(
              '${c.$3}',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            Text(
              c.$2 > 0 ? '+${c.$2}' : '${c.$2}',
              textAlign: TextAlign.right,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: c.$2 > 0 ? AppColors.primario : AppColors.error,
              ),
            ),
          ],
      ],
      etiquetaTotal: 'Clasificaciones afectadas',
      valorTotal: '${cambios.length}',
      textoConfirmar: 'Aplicar ajuste',
    );
    if (confirmado != true) return;

    setState(() => _guardando = true);

    try {
      for (final c in cambios) {
        await ref
            .read(ajustarCosechaProvider)
            .ejecutar(
              loteId: widget.loteId,
              clasificacionId: c.$1,
              diferenciaCajas: c.$2,
              motivo: _controladorMotivo.text.trim().isEmpty
                  ? null
                  : _controladorMotivo.text.trim(),
              fecha: _fecha,
            );
      }
      ref.invalidate(loteDetalleProvider(widget.loteId));
      ref.invalidate(ajustesCosechaPorLoteProvider(widget.loteId));
      ref.invalidate(cosechaAjustadaProvider(widget.loteId));
      ref.invalidate(rentabilidadLoteProvider(widget.loteId));
      ref.invalidate(resumenSectorProvider(widget.sectorId));
      if (mounted) Navigator.of(context).pop();
    } on AjusteExcedeCompromisoException catch (e) {
      setState(() => _error = e.toString());
    } on LoteCerradoException catch (e) {
      setState(() => _error = e.toString());
    } catch (e) {
      setState(
        () => _error = 'No se pudo aplicar el ajuste. Intenta de nuevo.',
      );
    } finally {
      if (mounted) setState(() => _guardando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final loteAsync = ref.watch(loteDetalleProvider(widget.loteId));
    final clasificacionesAsync = ref.watch(
      clasificacionesActivasProvider(widget.sectorId),
    );
    final cosechaAjustadaAsync = ref.watch(
      cosechaAjustadaProvider(widget.loteId),
    );
    final ventasAsync = ref.watch(ventasPorLoteProvider(widget.loteId));
    final mermasAsync = ref.watch(mermasPorLoteProvider(widget.loteId));

    return Scaffold(
      appBar: AppBar(title: const Text('Ajustar cosecha')),
      body: loteAsync.when(
        loading: () => const CargandoIndicador(),
        error: (_, _) => EstadoError(
          descripcion: 'No se pudo cargar el lote.',
          onReintentar: () =>
              ref.invalidate(loteDetalleProvider(widget.loteId)),
        ),
        data: (lote) {
          if (lote == null) {
            return const EstadoError(descripcion: 'Este lote ya no existe.');
          }
          if (lote.estado == EstadoLote.cerrado) {
            return const EstadoVacio(
              icono: CupertinoIcons.lock_fill,
              titulo: 'Lote cerrado',
              descripcion:
                  'No se puede ajustar la cosecha de un lote ya cerrado.',
            );
          }
          return clasificacionesAsync.when(
            loading: () => const CargandoIndicador(),
            error: (_, _) => EstadoError(
              descripcion: 'No se pudieron cargar las clasificaciones.',
              onReintentar: () => ref.invalidate(
                clasificacionesActivasProvider(widget.sectorId),
              ),
            ),
            data: (todas) => cosechaAjustadaAsync.when(
              loading: () => const CargandoIndicador(),
              error: (_, _) => EstadoError(
                descripcion: 'No se pudo calcular la cosecha actual.',
                onReintentar: () =>
                    ref.invalidate(cosechaAjustadaProvider(widget.loteId)),
              ),
              data: (cosechaAjustada) => ventasAsync.when(
                loading: () => const CargandoIndicador(),
                error: (_, _) => EstadoError(
                  descripcion: 'No se pudieron cargar las ventas del lote.',
                  onReintentar: () =>
                      ref.invalidate(ventasPorLoteProvider(widget.loteId)),
                ),
                data: (ventas) => mermasAsync.when(
                  loading: () => const CargandoIndicador(),
                  error: (_, _) => EstadoError(
                    descripcion: 'No se pudieron cargar las mermas del lote.',
                    onReintentar: () =>
                        ref.invalidate(mermasPorLoteProvider(widget.loteId)),
                  ),
                  data: (mermas) {
                    // Disponible = cantidad REAL cosechada (con ajuste
                    // aplicado si existe) menos lo ya vendido y lo
                    // registrado como merma. Calculado manualmente aquí
                    // (en vez de con CalculadoraDisponibilidadLote sobre
                    // lote.clasificaciones) para que SÍ tome en cuenta un
                    // ajuste de cosecha previo — de lo contrario "actual"
                    // y "disponible" quedan calculados sobre bases
                    // distintas (uno con el ajuste, otro sin él).
                    final disponibilidad =
                        <String, DisponibilidadClasificacion>{};
                    for (final c in lote.clasificaciones) {
                      final cantidadReal =
                          cosechaAjustada[c.clasificacionId]?.cantidadReal ??
                          c.cantidadCajas.valor;

                      final cajasVendidas = ventas
                          .where((v) => !v.estaAnulada)
                          .expand((v) => v.detalles)
                          .where((d) => d.clasificacionId == c.clasificacionId)
                          .fold<int>(
                            0,
                            (acc, d) => acc + d.cantidadCajas.valor,
                          );

                      final cajasMerma = mermas
                          .where((m) => m.clasificacionId == c.clasificacionId)
                          .fold<int>(
                            0,
                            (acc, m) => acc + m.cantidadCajas.valor,
                          );

                      disponibilidad[c.clasificacionId] =
                          DisponibilidadClasificacion(
                            clasificacionId: c.clasificacionId,
                            cosechadas: cantidadReal,
                            vendidas: cajasVendidas,
                            merma: cajasMerma,
                          );
                    }
                    _nombresPorId = {
                      for (final c in todas) c.sync.id: c.nombre,
                    };
                    if (!_filasInicializadas) {
                      for (final lc in lote.clasificaciones) {
                        final cantidadReal =
                            cosechaAjustada[lc.clasificacionId]?.cantidadReal ??
                            lc.cantidadCajas.valor;
                        _filas.add(
                          _FilaAjuste(
                            clasificacionId: lc.clasificacionId,
                            cantidadActual: cantidadReal,
                          ),
                        );
                      }
                      _filasInicializadas = true;
                    }
                    return _formulario(disponibilidad);
                  },
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _formulario(Map<String, DisponibilidadClasificacion> disponibilidad) {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: [
        Text(
          'Escribe la cantidad real de cada clasificación solo donde haya un error. Deja en blanco lo que ya está correcto.',
          style: Theme.of(
            context,
          ).textTheme.labelSmall?.copyWith(color: AppColors.textoSecundario),
        ),
        const SizedBox(height: AppSpacing.md),
        for (final fila in _filas)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.xs),
            child: _tarjetaAjuste(fila, disponibilidad),
          ),
        const SizedBox(height: AppSpacing.lg),
        Text(
          'Motivo (opcional)',
          style: Theme.of(context).textTheme.labelLarge,
        ),
        const SizedBox(height: AppSpacing.sm),
        TextFormField(
          controller: _controladorMotivo,
          decoration: const InputDecoration(
            hintText: 'Ej. conteo mal registrado',
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Text('Fecha del ajuste', style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: AppSpacing.sm),
        InkWell(
          borderRadius: BorderRadius.circular(AppRadius.sm),
          onTap: _elegirFecha,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.md,
            ),
            decoration: BoxDecoration(
              color: AppColors.surfaceElevada,
              borderRadius: BorderRadius.circular(AppRadius.sm),
            ),
            child: Row(
              children: [
                const Icon(
                  CupertinoIcons.calendar,
                  size: 18,
                  color: AppColors.textoSecundario,
                ),
                const SizedBox(width: AppSpacing.sm),
                Text(
                  '${_fecha.day}/${_fecha.month}/${_fecha.year}',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ],
            ),
          ),
        ),
        if (_error != null) ...[
          const SizedBox(height: AppSpacing.sm),
          Text(_error!, style: const TextStyle(color: AppColors.error)),
        ],
        const SizedBox(height: AppSpacing.lg),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: _guardando ? null : () => _guardar(disponibilidad),
            child: _guardando
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: AppColors.background,
                    ),
                  )
                : const Text('Guardar ajuste'),
          ),
        ),
      ],
    );
  }

  Widget _tarjetaAjuste(
    _FilaAjuste fila,
    Map<String, DisponibilidadClasificacion> disponibilidad,
  ) {
    final disponible = disponibilidad[fila.clasificacionId]?.disponibles ?? 0;
    // Lo comprometido (vendido + merma) es el piso al que se puede bajar
    // la cantidad real sin invalidar registros ya existentes.
    final comprometido = fila.cantidadActual - disponible;

    return StatefulBuilder(
      builder: (context, setLocal) {
        final texto = fila.controladorNuevaCantidad.text.trim();
        final nuevaCantidad = int.tryParse(texto);
        final excede = nuevaCantidad != null && nuevaCantidad < comprometido;

        return TarjetaClasificacionInput(
          nombre: _nombresPorId[fila.clasificacionId] ?? 'Clasificación',
          etiqueta: excede
              ? 'mín. $comprometido (comprometidas)'
              : 'Actual: ${fila.cantidadActual} · $disponible disp.',
          colorEtiqueta: excede ? AppColors.error : null,
          campos: [
            TextFormField(
              controller: fila.controladorNuevaCantidad,
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
              decoration: InputDecoration(
                hintText: '${fila.cantidadActual}',
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 10,
                ),
              ),
              onChanged: (_) => setLocal(() {}),
            ),
          ],
        );
      },
    );
  }
}
