import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'tables/catalogos_table.dart';
import 'tables/lotes_table.dart';
import 'tables/ventas_table.dart';
import 'tables/mermas_table.dart';
import 'tables/movimientos_caja_table.dart';
import 'tables/gastos_table.dart';
import 'tables/pagos_mano_obra_table.dart';
import 'tables/outbox_table.dart';
import 'tables/sync_cursors_table.dart';
import 'tables/compras_cajas_table.dart';

part 'database.g.dart';

@DriftDatabase(
  tables: [
    PerfilesNegocio,
    Sectores,
    Cultivos,
    Clasificaciones,
    Trabajadores,
    Actividades,
    CategoriasGasto,
    Clientes,
    Lotes,
    LoteClasificaciones,
    Ventas,
    AnulacionesVenta,
    VentaDetalles,
    Mermas,
    MovimientosCaja,
    Gastos,
    AnulacionesGasto,
    PagosManoObra,
    AnulacionesPagoManoObra,
    OutboxSync,
    SyncCursors,
    ComprasCajas,
    AbonosCompraCajas,
    AjustesCosecha,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_abrirConexion());

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (Migrator m) async {
          await m.createAll();
        },
        // cada cambio de esquema agrega
        // un bloque onUpgrade aquí, reflejando primero el cambio en el DDL
        // de Postgres  y luego en estas tablas.
      );
}

LazyDatabase _abrirConexion() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'agrofield.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
