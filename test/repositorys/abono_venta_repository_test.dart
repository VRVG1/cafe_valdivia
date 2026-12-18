import 'package:cafe_valdivia/core/models/articulo.dart';
import 'package:cafe_valdivia/core/models/cliente.dart';
import 'package:cafe_valdivia/core/models/detalle_venta.dart';
import 'package:cafe_valdivia/core/models/unidad_medida.dart';
import 'package:cafe_valdivia/core/models/venta.dart';
import 'package:cafe_valdivia/core/utils/exceptions.dart';
import 'package:cafe_valdivia/repositorys/abono_venta_repository.dart';
import 'package:cafe_valdivia/repositorys/articulo_repository.dart';
import 'package:cafe_valdivia/repositorys/cliente_repository.dart';
import 'package:cafe_valdivia/repositorys/unidad_medida_repository.dart';
import 'package:cafe_valdivia/repositorys/venta_repository.dart';
import 'package:cafe_valdivia/services/db_helper.dart';
import 'package:path/path.dart' as p;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  group('AbonoVentaRepository Tests', () {
    late DatabaseHelper dbHelper;
    late Database database;
    late AbonoVentaRepository repo;
    late int clienteId;
    late int ventaId;

    setUp(() async {
      final path = p.join(
        inMemoryDatabasePath,
        'test_abono_venta_repository.db',
      );
      await databaseFactory.deleteDatabase(path);
      database = await openDatabase(
        path,
        version: 14,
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
      final ventaRepo = VentaRepository(dbHelper, clienteRepo);
      repo = AbonoVentaRepository(dbHelper);

      final unidadId = await unidadRepo.create(
        const UnidadMedida(nombre: 'Kilo'),
      );
      final articuloId = await articuloRepo.create(
        Articulo(
          nombre: 'Cafe Test',
          tipo: ArticuloTipo.producto,
          idUnidad: unidadId,
          costoUnitario: 50,
          precioVenta: 320,
          stock: 1000,
        ),
      );
      clienteId = await clienteRepo.create(
        Cliente(
          nombre: 'Cliente Test',
          apellido: 'Apellido',
          telefono: '1234567890',
          email: 'cliente@test.com',
        ),
      );
      ventaId = await ventaRepo.registrarNuevaVenta(
        venta: Venta(
          idCliente: clienteId,
          fecha: DateTime.parse('2026-03-01T10:00:00.000'),
          pagado: false,
          estado: VentaEstado.pendiente,
        ),
        detallesVenta: [
          DetalleVenta(
            idVenta: 0,
            idArticulo: articuloId,
            cantidad: 5,
            precioUnitarioVenta: 320,
          ),
        ],
      );
    });

    tearDown(() async {
      await database.close();
    });

    test('abono parcial deja saldo y mantiene la venta impaga', () async {
      await repo.registrar(
        idVenta: ventaId,
        monto: 800,
        fecha: DateTime.parse('2026-03-01T11:00:00.000'),
        nota: 'Primer abono',
      );

      expect(await repo.saldo(ventaId), {
        'total': 1600.0,
        'abonado': 800.0,
        'saldo': 800.0,
      });

      final ventas = await dbHelper.query(
        'Venta',
        where: 'id_venta = ?',
        whereArgs: [ventaId],
      );
      expect(ventas.first['pagado'], 0);

      final abonos = await repo.obtenerPorVenta(ventaId);
      expect(abonos, hasLength(1));
      expect(abonos.first.monto, 800);
      expect(abonos.first.nota, 'Primer abono');

      final cuentas = await repo.cuentasPorCobrar(clienteId);
      expect(cuentas, hasLength(1));
      expect(cuentas.first['saldo'], 800.0);
    });

    test('el segundo abono liquida la venta', () async {
      await repo.registrar(
        idVenta: ventaId,
        monto: 800,
        fecha: DateTime.parse('2026-03-01T11:00:00.000'),
      );
      await repo.registrar(
        idVenta: ventaId,
        monto: 800,
        fecha: DateTime.parse('2026-03-04T11:00:00.000'),
        nota: 'Liquidación',
      );

      expect(await repo.saldo(ventaId), {
        'total': 1600.0,
        'abonado': 1600.0,
        'saldo': 0.0,
      });
      final ventas = await dbHelper.query(
        'Venta',
        where: 'id_venta = ?',
        whereArgs: [ventaId],
      );
      expect(ventas.first['pagado'], 1);
      expect(await repo.cuentasPorCobrar(clienteId), isEmpty);
    });

    test('rechaza abonos mayores al saldo', () async {
      expect(
        () => repo.registrar(
          idVenta: ventaId,
          monto: 1601,
          fecha: DateTime.parse('2026-03-01T11:00:00.000'),
        ),
        throwsA(isA<OperacionInvalidaException>()),
      );
      expect(await repo.obtenerPorVenta(ventaId), isEmpty);
    });

    test('anular un abono recalcula saldo y estado', () async {
      final idAbono = await repo.liquidar(ventaId);
      expect(idAbono, greaterThan(0));

      await repo.anular(idAbono);

      expect(await repo.saldo(ventaId), {
        'total': 1600.0,
        'abonado': 0.0,
        'saldo': 1600.0,
      });
      final ventas = await dbHelper.query(
        'Venta',
        where: 'id_venta = ?',
        whereArgs: [ventaId],
      );
      expect(ventas.first['pagado'], 0);
    });

    test('la migración v13 a v14 crea abonos para ventas pagadas', () async {
      final path = p.join(inMemoryDatabasePath, 'test_abono_migration.db');
      await databaseFactory.deleteDatabase(path);
      final oldDb = await openDatabase(
        path,
        version: 13,
        onCreate: (db, version) async {
          await DatabaseHelper().testOnCreate(db, version);
        },
        onConfigure: (db) async {
          await DatabaseHelper().testOnConfigure(db);
        },
      );
      addTearDown(() async {
        if (oldDb.isOpen) await oldDb.close();
      });

      final helper = DatabaseHelper();
      helper.setMockDatabase(oldDb);
      final unidadRepo = UnidadMedidaRepository(helper);
      final articuloRepo = ArticuloRepository(helper, unidadRepo);
      final clienteRepo = ClienteRepository(helper);
      final ventaRepo = VentaRepository(helper, clienteRepo);

      final unidadId = await unidadRepo.create(
        const UnidadMedida(nombre: 'Kilo'),
      );
      final articuloId = await articuloRepo.create(
        Articulo(
          nombre: 'Cafe Migrado',
          tipo: ArticuloTipo.producto,
          idUnidad: unidadId,
          costoUnitario: 50,
          precioVenta: 320,
          stock: 100,
        ),
      );
      final clienteMigradoId = await clienteRepo.create(
        Cliente(
          nombre: 'Cliente Migrado',
          apellido: 'Apellido',
          telefono: '1234567890',
          email: 'migrado@test.com',
        ),
      );
      final ventaMigradaId = await ventaRepo.registrarNuevaVenta(
        venta: Venta(
          idCliente: clienteMigradoId,
          fecha: DateTime.parse('2026-02-01T10:00:00.000'),
          pagado: true,
          estado: VentaEstado.pendiente,
        ),
        detallesVenta: [
          DetalleVenta(
            idVenta: 0,
            idArticulo: articuloId,
            cantidad: 5,
            precioUnitarioVenta: 320,
          ),
        ],
      );

      await helper.testOnUpgrade(oldDb, 13, 14);

      final abonos = await AbonoVentaRepository(
        helper,
      ).obtenerPorVenta(ventaMigradaId);
      expect(abonos, hasLength(1));
      expect(abonos.first.monto, 1600);
      expect(abonos.first.nota, 'Abono migrado');

      final ventas = await oldDb.query(
        'Venta',
        where: 'id_venta = ?',
        whereArgs: [ventaMigradaId],
      );
      expect(ventas.first['pagado'], 1);
    });
  });
}
