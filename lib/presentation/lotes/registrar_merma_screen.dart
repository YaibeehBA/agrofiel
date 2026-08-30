import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:agrofield_app/domain/entities/lote.dart';
import 'package:agrofield_app/domain/services/calculadora_disponibilidad_lote.dart' show CantidadExcedeDisponibleException;
import 'package:agrofield_app/application/lotes/ajustar_cosecha.dart' show LoteCerradoException;
import '../../core/theme/app_theme.dart';
import '../../core/di/providers.dart';
import '../../shared/widgets/estados.dart';
import '../sectores/sectores_providers.dart';
import 'lotes_providers.dart';

class RegistrarMermaScreen extends ConsumerStatefulWidget {
  final String loteId;
  final String sectorId;
  const RegistrarMermaScreen(
      {super.key, required this.loteId, required this.sectorId});

  @override
  ConsumerState<RegistrarMermaScreen> createState() =>
      _RegistrarMermaScreenState();
}

class _RegistrarMermaScreenState extends ConsumerState<RegistrarMermaScreen> {
  final _formKey = GlobalKey<FormState>();
  String? _clasificacionId;
  DateTime _fecha = DateTime.now();
  final _controladorCantidad = TextEditingController();
  final _controladorMotivo = TextEditingController();
  bool _guardando = false;
  String? _error;

  @override
  void dispose() {
    _controladorCantidad.dispose();
    _controladorMotivo.dispose();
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
          colorScheme: Theme.of(context)
              .colorScheme
              .copyWith(primary: AppColors.primario, surface: AppColors.surface),
        ),
        child: child!,
      ),
    );
    if (elegida != null) setState(() => _fecha = elegida);
  }

  Future<void> _guardar() async {
    if (_clasificacionId == null) {
      setState(() => _error = 'Selecciona qué clasificación se perdió');
      return;
    }
    final cantidad = int.tryParse(_controladorCantidad.text.trim());
    if (cantidad == null || cantidad <= 0) {
      setState(() => _error = 'Ingresa una cantidad de cajas válida');
      return;
    }

    setState(() {
      _guardando = true;
      _error = null;
    });

    try {
      await ref.read(registrarMermaProvider).ejecutar(
            loteId: widget.loteId,
            clasificacionId: _clasificacionId!,
            cantidadCajas: cantidad,
            motivo: _controladorMotivo.text.trim().isEmpty
                ? null
                : _controladorMotivo.text.trim(),
            fecha: _fecha,
          );
      ref.invalidate(mermasPorLoteProvider(widget.loteId));
      ref.invalidate(rentabilidadLoteProvider(widget.loteId));
      ref.invalidate(resumenSectorProvider(widget.sectorId));
      ref.invalidate(lotesPorSectorProvider(widget.sectorId));
      if (mounted) Navigator.of(context).pop();
    } on CantidadExcedeDisponibleException catch (e) {
      setState(() => _error =
          'Pediste ${e.solicitado} cajas pero solo quedan ${e.disponible} disponibles de esa clasificación.');
    } on LoteCerradoException {
      setState(() => _error =
          'No se puede registrar la merma: el lote ya fue cerrado.');
    } catch (e) {
      setState(() => _error = 'No se pudo registrar la merma. Intenta de nuevo.');
    } finally {
      if (mounted) setState(() => _guardando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final loteAsync = ref.watch(loteDetalleProvider(widget.loteId));
    final clasificacionesAsync =
        ref.watch(clasificacionesActivasProvider(widget.sectorId));
    final ventasAsync = ref.watch(ventasPorLoteProvider(widget.loteId));
    final mermasAsync = ref.watch(mermasPorLoteProvider(widget.loteId));
    // Necesario para que la disponibilidad refleje ajustes de cosecha
    // posteriores al registro original (ver AjustarCosechaScreen). Sin
    // esto, la disponibilidad se calculaba sobre lote.clasificaciones
    // (la cantidad ORIGINAL) y nunca sobre la cantidad ya corregida.
    final cosechaAjustadaAsync =
        ref.watch(cosechaAjustadaProvider(widget.loteId));

    return Scaffold(
      appBar: AppBar(title: const Text('Registrar merma')),
      body: loteAsync.when(
        loading: () => const CargandoIndicador(),
        error: (_, _) => EstadoError(
          descripcion: 'No se pudo cargar el lote.',
          onReintentar: () => ref.invalidate(loteDetalleProvider(widget.loteId)),
        ),
        data: (lote) {
          if (lote == null) {
            return const EstadoError(descripcion: 'Este lote ya no existe.');
          }
          return clasificacionesAsync.when(
            loading: () => const CargandoIndicador(),
            error: (_, _) => EstadoError(
              descripcion: 'No se pudieron cargar las clasificaciones.',
              onReintentar: () => ref
                  .invalidate(clasificacionesActivasProvider(widget.sectorId)),
            ),
            data: (todas) => ventasAsync.when(
              loading: () => const CargandoIndicador(),
              error: (_, _) => const CargandoIndicador(),
              data: (ventas) => mermasAsync.when(
                loading: () => const CargandoIndicador(),
                error: (_, _) => const CargandoIndicador(),
                data: (mermas) => cosechaAjustadaAsync.when(
                  loading: () => const CargandoIndicador(),
                  error: (_, _) => const CargandoIndicador(),
                  data: (cosechaAjustada) {
                    final nombresPorId = {
                      for (final c in todas) c.sync.id: c.nombre
                    };

                    // Disponible = cantidad REAL cosechada (con ajuste
                    // aplicado si existe) menos lo ya vendido y lo
                    // registrado como merma. Calculado manualmente aquí
                    // (en vez de con CalculadoraDisponibilidadLote sobre
                    // lote.clasificaciones) para que SÍ tome en cuenta un
                    // ajuste de cosecha posterior.
                    final disponibilidad = <String, int>{};
                    for (final c in lote.clasificaciones) {
                      final cantidadReal = cosechaAjustada[c.clasificacionId]
                              ?.cantidadReal ??
                          c.cantidadCajas.valor;

                      final cajasVendidas = ventas
                          .where((v) => !v.estaAnulada)
                          .expand((v) => v.detalles)
                          .where((d) => d.clasificacionId == c.clasificacionId)
                          .fold<int>(0, (acc, d) => acc + d.cantidadCajas.valor);

                      final cajasMerma = mermas
                          .where((m) => m.clasificacionId == c.clasificacionId)
                          .fold<int>(0, (acc, m) => acc + m.cantidadCajas.valor);

                      disponibilidad[c.clasificacionId] =
                          cantidadReal - cajasVendidas - cajasMerma;
                    }

                    return _formulario(
                      clasificacionesDelLote: lote.clasificaciones,
                      nombresPorId: nombresPorId,
                      disponibilidad: disponibilidad,
                    );
                  },
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _formulario({
    required List<LoteClasificacion> clasificacionesDelLote,
    required Map<String, String> nombresPorId,
    required Map<String, int> disponibilidad,
  }) {
    if (clasificacionesDelLote.isEmpty) {
      return const EstadoVacio(
        icono: CupertinoIcons.exclamationmark_triangle,
        titulo: 'Este lote no tiene clasificaciones',
        descripcion:
            'No se puede registrar una merma porque el lote no tiene cajas cosechadas registradas.',
      );
    }

    final disponibleSeleccion =
        _clasificacionId != null ? disponibilidad[_clasificacionId] ?? 0 : null;

    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          Text('¿Qué se perdió?', style: Theme.of(context).textTheme.labelLarge),
          const SizedBox(height: AppSpacing.sm),
          DropdownButtonFormField<String>(
            initialValue: _clasificacionId,
            hint: const Text('Clasificación'),
            isExpanded: true,
            items: clasificacionesDelLote.map((c) {
              final disponible = disponibilidad[c.clasificacionId] ?? 0;
              final nombre = nombresPorId[c.clasificacionId] ?? 'Clasificación';
              return DropdownMenuItem(
                value: c.clasificacionId,
                child: Text('$nombre — $disponible disp.'),
              );
            }).toList(),
            onChanged: (valor) => setState(() => _clasificacionId = valor),
          ),
          if (disponibleSeleccion != null) ...[
            const SizedBox(height: 4),
            Padding(
              padding: const EdgeInsets.only(left: AppSpacing.xs),
              child: Text(
                'Quedan $disponibleSeleccion cajas disponibles de esta clasificación',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: disponibleSeleccion > 0
                          ? AppColors.textoSecundario
                          : AppColors.error,
                    ),
              ),
            ),
          ],
          const SizedBox(height: AppSpacing.lg),
          Text('Cantidad de cajas perdidas',
              style: Theme.of(context).textTheme.labelLarge),
          const SizedBox(height: AppSpacing.sm),
          TextFormField(
            controller: _controladorCantidad,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(hintText: 'Ej. 5'),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text('Motivo (opcional)', style: Theme.of(context).textTheme.labelLarge),
          const SizedBox(height: AppSpacing.sm),
          TextFormField(
            controller: _controladorMotivo,
            decoration: const InputDecoration(hintText: 'Ej. daño por transporte'),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text('Fecha', style: Theme.of(context).textTheme.labelLarge),
          const SizedBox(height: AppSpacing.sm),
          InkWell(
            borderRadius: BorderRadius.circular(AppRadius.sm),
            onTap: _elegirFecha,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md, vertical: AppSpacing.md),
              decoration: BoxDecoration(
                color: AppColors.surfaceElevada,
                borderRadius: BorderRadius.circular(AppRadius.sm),
              ),
              child: Row(
                children: [
                  const Icon(CupertinoIcons.calendar,
                      size: 18, color: AppColors.textoSecundario),
                  const SizedBox(width: AppSpacing.sm),
                  Text('${_fecha.day}/${_fecha.month}/${_fecha.year}',
                      style: Theme.of(context).textTheme.bodyLarge),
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
              onPressed: _guardando ? null : _guardar,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.error,
                foregroundColor: AppColors.textoPrimario,
              ),
              child: _guardando
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: AppColors.textoPrimario),
                    )
                  : const Text('Registrar merma'),
            ),
          ),
        ],
      ),
    );
  }
}