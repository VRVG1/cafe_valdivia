import 'package:cafe_valdivia/repositorys/cliente_repository.dart';
import 'package:cafe_valdivia/repositorys/venta_repository.dart';
import 'package:cafe_valdivia/services/db_helper.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  test('saldo y filtros de ventas pendientes', () async {
    final db = await databaseFactory.openDatabase(
      inMemoryDatabasePath,
      options: OpenDatabaseOptions(
        version: DatabaseHelper.schemaVersion,
        onCreate: (db, version) => DatabaseHelper().testOnCreate(db, version),
        onConfigure: (db) => DatabaseHelper().testOnConfigure(db),
      ),
    );

    final helper = DatabaseHelper();
    helper.setMockDatabase(db);
    addTearDown(() async {
      await helper.closeAndReset();
    });

    final repo = VentaRepository(helper, ClienteRepository(helper));

    final clienteId = await db.insert('Cliente', {
      'nombre': 'Cliente',
      'apellido': 'Prueba',
    });
    final unidadId = await db.insert('Unidad_Medida', {'nombre': 'Kilo'});
    final articuloId = await db.insert('Articulo', {
      'nombre': 'Cafe',
      'tipo': 'PRODUCTO',
      'id_unidad': unidadId,
      'precio_venta': 100,
      'stock': 1000,
    });

    Future<int> crearVenta({
      required int pagado,
      required String estado,
      required double abono,
    }) async {
      final ventaId = await db.insert('Venta', {
        'id_cliente': clienteId,
        'fecha': DateTime.now().toIso8601String(),
        'pagado': pagado,
        'estado': estado,
      });
      await db.insert('Detalle_Venta', {
        'id_venta': ventaId,
        'id_articulo': articuloId,
        'cantidad': 1,
        'precio_unitario_venta': 100,
      });
      if (abono > 0) {
        await db.insert('Abono_Venta', {
          'id_venta': ventaId,
          'monto': abono,
          'fecha': DateTime.now().toIso8601String(),
        });
      }
      return ventaId;
    }

    final pendienteId = await crearVenta(
      pagado: 0,
      estado: 'pendiente',
      abono: 0,
    );
    final parcialId = await crearVenta(
      pagado: 0,
      estado: 'completado',
      abono: 40,
    );
    final pagadaId = await crearVenta(
      pagado: 1,
      estado: 'completado',
      abono: 100,
    );
    final marcadaPagadaConSaldoId = await crearVenta(
      pagado: 1,
      estado: 'completado',
      abono: 25,
    );

    final todas = await repo.getAllFullVentas();
    expect(todas, hasLength(4));

    final saldos = {
      for (final venta in todas)
        venta['venta']['id_venta']: venta['venta']['saldo'],
    };
    expect(saldos[pendienteId], 100);
    expect(saldos[parcialId], 60);
    expect(saldos[pagadaId], 0);
    expect(saldos[marcadaPagadaConSaldoId], 75);

    final pendientes = await repo.getFilteredFullVentas(soloPendientes: true);
    expect(pendientes.map((venta) => venta['venta']['id_venta']).toSet(), {
      pendienteId,
      parcialId,
      marcadaPagadaConSaldoId,
    });

    final noPagadas = await repo.getFilteredFullVentas(
      pagado: false,
      incluirPendientesEnNoPagados: true,
    );
    expect(noPagadas.map((venta) => venta['venta']['id_venta']).toSet(), {
      pendienteId,
      parcialId,
      marcadaPagadaConSaldoId,
    });

    final pagadas = await repo.getFilteredFullVentas(pagado: true);
    expect(pagadas.map((venta) => venta['venta']['id_venta']).toSet(), {
      pagadaId,
      marcadaPagadaConSaldoId,
    });
  });
}
