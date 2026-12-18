import 'package:cafe_valdivia/core/models/articulo.dart';
import 'package:cafe_valdivia/core/models/cliente.dart';
import 'package:cafe_valdivia/core/models/proveedor.dart';
import 'package:cafe_valdivia/core/models/unidad_medida.dart';
import 'package:cafe_valdivia/repositorys/articulo_repository.dart';
import 'package:cafe_valdivia/repositorys/cliente_repository.dart';
import 'package:cafe_valdivia/repositorys/compra_repository.dart';
import 'package:cafe_valdivia/repositorys/proveedor_repository.dart';
import 'package:cafe_valdivia/repositorys/unidad_medida_repository.dart';
import 'package:cafe_valdivia/repositorys/venta_repository.dart';
import 'package:cafe_valdivia/services/db_helper.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  group('consultas diarias para el detalle del PDF', () {
    late DatabaseHelper dbHelper;
    late Database database;
    late VentaRepository ventaRepo;
    late CompraRepository compraRepo;
    late int articuloId;
    late int clienteId;
    late int proveedorId;

    setUp(() async {
      final path = p.join(inMemoryDatabasePath, 'test_movimientos_por_dia.db');
      await databaseFactory.deleteDatabase(path);
      database = await openDatabase(
        path,
        version: DatabaseHelper.schemaVersion,
        onCreate: (db, version) async {
          await DatabaseHelper().testOnCreate(db, version);
        },
        onConfigure: (db) async {
          await DatabaseHelper().testOnConfigure(db);
        },
      );
      dbHelper = DatabaseHelper();
      dbHelper.setMockDatabase(database);

      final unidadRepo = UnidadMedidaRepository(dbHelper);
      final articuloRepo = ArticuloRepository(dbHelper, unidadRepo);
      final clienteRepo = ClienteRepository(dbHelper);
      final proveedorRepo = ProveedorRepository(dbHelper);
      ventaRepo = VentaRepository(dbHelper, clienteRepo);
      compraRepo = CompraRepository(dbHelper, proveedorRepo, articuloRepo);

      final unidadId = await unidadRepo.create(
        const UnidadMedida(nombre: 'Kilogramos'),
      );
      articuloId = await articuloRepo.create(
        Articulo(
          nombre: 'Café',
          tipo: ArticuloTipo.producto,
          idUnidad: unidadId,
          costoUnitario: 10,
          precioVenta: 100,
          stock: 50,
        ),
      );
      clienteId = await clienteRepo.create(
        const Cliente(nombre: 'Ana', apellido: 'Pérez'),
      );
      proveedorId = await proveedorRepo.create(
        const Proveedor(nombre: 'Proveedor'),
      );
    });

    tearDown(() async {
      if (database.isOpen) await database.close();
    });

    Future<void> crearVenta(String fecha, double total) async {
      final id = await database.insert('Venta', {
        'id_cliente': clienteId,
        'fecha': fecha,
        'pagado': 1,
      });
      await database.insert('Detalle_Venta', {
        'id_venta': id,
        'id_articulo': articuloId,
        'cantidad': 1.0,
        'precio_unitario_venta': total,
      });
    }

    Future<void> crearCompra(String fecha, double total) async {
      final id = await database.insert('Compra', {
        'id_proveedor': proveedorId,
        'fecha': fecha,
        'pagado': 1,
      });
      await database.insert('Detalle_Compra', {
        'id_compra': id,
        'id_articulo': articuloId,
        'cantidad': 1.0,
        'precio_unitario_compra': total,
      });
    }

    test('ventasPorDia expone fecha y ordena cronológicamente', () async {
      await crearVenta('2026-03-20T10:00:00', 300);
      await crearVenta('2026-03-02T10:00:00', 100);
      await crearVenta('2026-03-11T10:00:00', 200);

      const rango = ('2026-03-01', '2026-03-31');
      final filas = await ventaRepo.ventasPorDia(rango.$1, rango.$2);

      expect(filas.map((fila) => fila['fecha']).toList(), [
        '2026-03-02',
        '2026-03-11',
        '2026-03-20',
      ]);
      expect(filas.map((fila) => fila['total_venta']).toList(), [
        100.0,
        200.0,
        300.0,
      ]);
    });

    test('comprasPorDia expone fecha y ordena cronológicamente', () async {
      await crearCompra('2026-03-20T10:00:00', 30);
      await crearCompra('2026-03-02T10:00:00', 10);
      await crearCompra('2026-03-11T10:00:00', 20);

      const rango = ('2026-03-01', '2026-03-31');
      final filas = await compraRepo.comprasPorDia(rango.$1, rango.$2);

      expect(filas.map((fila) => fila['fecha']).toList(), [
        '2026-03-02',
        '2026-03-11',
        '2026-03-20',
      ]);
      expect(filas.map((fila) => fila['total_compra']).toList(), [
        10.0,
        20.0,
        30.0,
      ]);
    });
  });
}
