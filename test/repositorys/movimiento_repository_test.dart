import 'package:cafe_valdivia/core/models/rango_fechas.dart';
import 'package:cafe_valdivia/repositorys/movimiento_repository.dart';
import 'package:cafe_valdivia/services/db_helper.dart';
import 'package:path/path.dart' as p;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  group('MovimientoRepository Tests', () {
    late DatabaseHelper databaseHelper;
    late MovimientoRepository repo;
    late Database database;
    late String path;

    setUp(() async {
      path = p.join(inMemoryDatabasePath, 'test_movimiento_repository.db');
      await databaseFactory.deleteDatabase(path);

      database = await openDatabase(
        path,
        version: 13,
        onCreate: (db, version) async {
          await DatabaseHelper().testOnCreate(db, version);
        },
        onConfigure: (db) async {
          await DatabaseHelper().testOnConfigure(db);
        },
      );

      databaseHelper = DatabaseHelper();
      databaseHelper.setMockDatabase(database);
      repo = MovimientoRepository(databaseHelper);
    });

    tearDown(() async {
      if (database.isOpen) await database.close();
    });

    Future<int> crearUnidad() =>
        database.insert('Unidad_Medida', {'nombre': 'Kilogramo'});

    Future<int> crearProveedor() =>
        database.insert('Proveedor', {'nombre': 'Proveedor Test'});

    Future<int> crearCliente() =>
        database.insert('Cliente', {'nombre': 'Cliente', 'apellido': 'Test'});

    Future<int> crearArticulo(int unidadId, [String? nombre]) =>
        database.insert('Articulo', {
          'nombre':
              nombre ?? 'Cafe Test ${DateTime.now().microsecondsSinceEpoch}',
          'id_unidad': unidadId,
          'costo_unitario': 10,
          'precio_venta': 100,
          'stock': 100.0,
        });

    test('devuelve los 12 meses del anio solicitado', () async {
      final resultado = await repo.movimientoMensual(anio: 2026);

      expect(resultado.length, 12);
      expect(resultado.first['periodo'], '2026-01');
      expect(resultado.last['periodo'], '2026-12');
      expect(resultado.first['nombre_mes'], 'Ene');
      expect(resultado.last['nombre_mes'], 'Dic');
      // Los periodos vienen ordenados de mas antiguo a mas reciente.
      expect(
        (resultado.first['periodo'] as String).compareTo(
          resultado.last['periodo'] as String,
        ),
        lessThan(0),
      );
    });

    test('sin argumento usa el anio en curso', () async {
      final resultado = await repo.movimientoMensual();
      final anioActual = DateTime.now().year;

      expect(resultado.length, 12);
      expect(resultado.first['periodo'], '$anioActual-01');
      expect(resultado.last['periodo'], '$anioActual-12');
    });

    test('los meses sin movimientos vienen en cero', () async {
      final resultado = await repo.movimientoMensual(anio: 2026);

      for (final fila in resultado) {
        expect(fila['num_ventas'], 0);
        expect(fila['total_ventas'], 0.0);
        expect(fila['num_compras'], 0);
        expect(fila['total_compras'], 0.0);
      }
    });

    test('suma las ventas y compras en el mes que corresponde', () async {
      final unidadId = await crearUnidad();
      final articuloId = await crearArticulo(unidadId);
      final clienteId = await crearCliente();
      final proveedorId = await crearProveedor();

      const fecha = '2026-03-15T09:00:00.000';

      final ventaId = await database.insert('Venta', {
        'id_cliente': clienteId,
        'fecha': fecha,
        'pagado': 1,
      });
      await database.insert('Detalle_Venta', {
        'id_venta': ventaId,
        'id_articulo': articuloId,
        'cantidad': 2.0,
        'precio_unitario_venta': 100.0,
      });

      final compraId = await database.insert('Compra', {
        'id_proveedor': proveedorId,
        'fecha': fecha,
        'pagado': 1,
      });
      await database.insert('Detalle_Compra', {
        'id_compra': compraId,
        'id_articulo': articuloId,
        'cantidad': 3.0,
        'precio_unitario_compra': 50.0,
      });

      final resultado = await repo.movimientoMensual(anio: 2026);
      final marzo = resultado[2];

      expect(marzo['periodo'], '2026-03');
      expect(marzo['nombre_mes'], 'Mar');
      expect(marzo['num_ventas'], 1);
      expect(marzo['total_ventas'], 200.0);
      expect(marzo['num_compras'], 1);
      expect(marzo['total_compras'], 150.0);

      // Los meses siguientes al de los movimientos siguen en cero.
      expect(resultado[3]['total_ventas'], 0.0);
      expect(resultado[11]['periodo'], '2026-12');
      expect(resultado[11]['total_ventas'], 0.0);
    });

    test(
      'movimientoHistorico devuelve solo los periodos con movimientos',
      () async {
        final unidadId = await crearUnidad();
        final articuloId = await crearArticulo(unidadId);
        final clienteId = await crearCliente();

        final ventaId = await database.insert('Venta', {
          'id_cliente': clienteId,
          'fecha': '2025-04-10T10:00:00.000',
          'pagado': 1,
        });
        await database.insert('Detalle_Venta', {
          'id_venta': ventaId,
          'id_articulo': articuloId,
          'cantidad': 1.5,
          'precio_unitario_venta': 100.0,
        });

        final resultado = await repo.movimientoHistorico();

        expect(resultado, hasLength(1));
        expect(resultado.first['periodo'], '2025-04');
        expect(resultado.first['nombre_mes'], 'Abr 2025');
        expect(resultado.first['total_ventas'], 150.0);
      },
    );

    test(
      'topProductos y topClientes respetan el rango y ordenan por monto',
      () async {
        final unidadId = await crearUnidad();
        final cafeClaro = await crearArticulo(unidadId, 'Cafe Claro');
        final cafeOscuro = await crearArticulo(unidadId, 'Cafe Oscuro');
        final clienteId = await crearCliente();

        Future<int> crearVenta(
          String fecha,
          int articuloId,
          double precio,
        ) async {
          final ventaId = await database.insert('Venta', {
            'id_cliente': clienteId,
            'fecha': fecha,
            'pagado': 1,
          });
          await database.insert('Detalle_Venta', {
            'id_venta': ventaId,
            'id_articulo': articuloId,
            'cantidad': 1.0,
            'precio_unitario_venta': precio,
          });
          return ventaId;
        }

        await crearVenta('2026-03-10T10:00:00.000', cafeClaro, 200);
        await crearVenta('2026-03-20T10:00:00.000', cafeOscuro, 300);
        // Fuera del rango: no debe influir en los rankings.
        await crearVenta('2026-05-10T10:00:00.000', cafeOscuro, 1000);

        const rango = RangoFechas('2026-03-01', '2026-03-31');

        final productos = await repo.topProductos(rango: rango);
        expect(productos, hasLength(2));
        expect(productos.first['nombre'], 'Cafe Oscuro');
        expect(productos.first['total'], 300.0);
        expect(productos.last['total'], 200.0);

        final clientes = await repo.topClientes(rango: rango);
        expect(clientes, hasLength(1));
        expect(clientes.first['nombre'], 'Cliente Test');
        expect(clientes.first['num_ventas'], 2);
        expect(clientes.first['total'], 500.0);
      },
    );

    test('unidadesVendidas respeta el rango de fechas', () async {
      final unidadId = await crearUnidad();
      final articuloId = await crearArticulo(unidadId);
      final clienteId = await crearCliente();

      Future<void> crearVenta(String fecha, double cantidad) async {
        final ventaId = await database.insert('Venta', {
          'id_cliente': clienteId,
          'fecha': fecha,
          'pagado': 1,
        });
        await database.insert('Detalle_Venta', {
          'id_venta': ventaId,
          'id_articulo': articuloId,
          'cantidad': cantidad,
          'precio_unitario_venta': 10.0,
        });
      }

      await crearVenta('2026-03-10T10:00:00.000', 1.5);
      await crearVenta('2026-03-20T10:00:00.000', 2.0);
      // Fuera del rango: no debe contarse.
      await crearVenta('2026-05-10T10:00:00.000', 10.0);

      const rango = RangoFechas('2026-03-01', '2026-03-31');
      expect(await repo.unidadesVendidas(rango: rango), 3.5);
    });
  });
}
