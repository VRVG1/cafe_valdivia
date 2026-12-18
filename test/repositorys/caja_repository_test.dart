import 'package:cafe_valdivia/core/models/articulo.dart';
import 'package:cafe_valdivia/core/models/caja.dart';
import 'package:cafe_valdivia/core/models/cliente.dart';
import 'package:cafe_valdivia/core/models/cuenta_digital.dart';
import 'package:cafe_valdivia/core/models/detalle_venta.dart';
import 'package:cafe_valdivia/core/models/unidad_medida.dart';
import 'package:cafe_valdivia/core/models/venta.dart';
import 'package:cafe_valdivia/repositorys/abono_venta_repository.dart';
import 'package:cafe_valdivia/repositorys/articulo_repository.dart';
import 'package:cafe_valdivia/repositorys/caja_repository.dart';
import 'package:cafe_valdivia/repositorys/cliente_repository.dart';
import 'package:cafe_valdivia/repositorys/cuenta_digital_repository.dart';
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

  group('CajaRepository', () {
    late DatabaseHelper dbHelper;
    late Database database;
    late CajaRepository cajaRepo;
    late CuentaDigitalRepository cuentaRepo;
    late VentaRepository ventaRepo;
    late AbonoVentaRepository abonoRepo;

    late int clienteId;
    late int articuloId;
    late int ventaDelDiaId;
    late int ventaCanceladaId;

    setUp(() async {
      final path = p.join(inMemoryDatabasePath, 'test_caja_repository.db');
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
      ventaRepo = VentaRepository(dbHelper, clienteRepo);
      abonoRepo = AbonoVentaRepository(dbHelper);
      cajaRepo = CajaRepository(dbHelper);
      cuentaRepo = CuentaDigitalRepository(dbHelper);

      final unidadId = await unidadRepo.create(
        const UnidadMedida(nombre: 'Unidad'),
      );
      articuloId = await articuloRepo.create(
        Articulo(
          nombre: 'Cafe de prueba',
          tipo: ArticuloTipo.producto,
          idUnidad: unidadId,
          costoUnitario: 100,
          precioVenta: 320,
          stock: 1000,
        ),
      );
      clienteId = await clienteRepo.create(
        const Cliente(
          nombre: 'Cliente',
          apellido: 'Caja',
          telefono: '123456789',
          email: 'caja@test.com',
        ),
      );

      ventaDelDiaId = await _crearVenta(
        ventaRepo: ventaRepo,
        clienteId: clienteId,
        articuloId: articuloId,
        fecha: DateTime.parse('2026-03-01T10:00:00.000'),
        cantidad: 5,
      );
      ventaCanceladaId = await _crearVenta(
        ventaRepo: ventaRepo,
        clienteId: clienteId,
        articuloId: articuloId,
        fecha: DateTime.parse('2026-03-01T18:00:00.000'),
        cantidad: 2,
      );
      await _crearVenta(
        ventaRepo: ventaRepo,
        clienteId: clienteId,
        articuloId: articuloId,
        fecha: DateTime.parse('2026-03-02T10:00:00.000'),
        cantidad: 1,
      );
      await ventaRepo.markAsNulled(ventaCanceladaId);

      await abonoRepo.registrar(
        idVenta: ventaDelDiaId,
        monto: 800,
        fecha: DateTime.parse('2026-03-01T12:00:00.000'),
        nota: 'Abono del día',
      );
    });

    tearDown(() async {
      if (database.isOpen) await database.close();
    });

    test('resume solo las ventas activas del día y sus abonos', () async {
      final resumen = await cajaRepo.resumenVentasDia(
        DateTime.parse('2026-03-01T23:59:00.000'),
      );

      expect(resumen.numVentas, 1);
      expect(resumen.totalVentas, 1600);
      expect(resumen.totalAbonos, 800);
    });

    test(
      'guarda el conteo, calcula la diferencia y reemplaza al reguardar',
      () async {
        final cuentaId = await cuentaRepo.create(
          const CuentaDigital(
            nombre: 'Banco Estado',
            tipo: TipoCuentaDigital.banco,
          ),
        );
        final resumen = await cajaRepo.resumenVentasDia(
          DateTime.parse('2026-03-01T10:00:00.000'),
        );

        await cajaRepo.guardarCaja(
          fecha: DateTime.parse('2026-03-01T10:00:00.000'),
          resumen: resumen,
          cantidades: {1000: 2, 500: 1, 100: 1},
          saldosCuenta: {cuentaId: 400},
          notas: 'Primer cierre',
        );

        final primera = await cajaRepo.obtenerCaja(
          DateTime.parse('2026-03-01T10:00:00.000'),
        );

        expect(primera.caja, isNotNull);
        expect(primera.caja!.totalEfectivo, 2600);
        expect(primera.caja!.totalDigital, 400);
        expect(primera.caja!.totalContado, 3000);
        expect(primera.caja!.diferencia, 1400);
        expect(primera.caja!.notas, 'Primer cierre');
        expect(primera.caja!.bloqueada, isTrue);
        expect(primera.cantidades, {1000: 2, 500: 1, 100: 1});
        expect(primera.saldosCuenta, {cuentaId: 400});

        await cajaRepo.desbloquearCaja(
          DateTime.parse('2026-03-01T10:00:00.000'),
        );

        await cajaRepo.guardarCaja(
          fecha: DateTime.parse('2026-03-01T10:00:00.000'),
          resumen: resumen,
          cantidades: {1000: 1},
          saldosCuenta: {cuentaId: 0},
          notas: null,
        );

        final segunda = await cajaRepo.obtenerCaja(
          DateTime.parse('2026-03-01T10:00:00.000'),
        );

        expect(segunda.caja!.totalEfectivo, 1000);
        expect(segunda.caja!.totalDigital, 0);
        expect(segunda.caja!.diferencia, -600);
        expect(segunda.caja!.notas, isNull);
        expect(segunda.cantidades, {1000: 1});
        expect(segunda.saldosCuenta, isEmpty);

        final historial = await cajaRepo.historial();
        expect(historial, hasLength(1));
      },
    );

    test('puede validar contra los cobros del día', () async {
      final resumen = await cajaRepo.resumenVentasDia(
        DateTime.parse('2026-03-01T10:00:00.000'),
      );

      await cajaRepo.guardarCaja(
        fecha: DateTime.parse('2026-03-01T10:00:00.000'),
        resumen: resumen,
        cantidades: {1000: 1},
        saldosCuenta: const {},
        baseValidacion: BaseValidacionCaja.cobros,
      );

      final caja = await cajaRepo.obtenerCaja(
        DateTime.parse('2026-03-01T10:00:00.000'),
      );

      expect(caja.caja!.baseValidacion, BaseValidacionCaja.cobros);
      expect(caja.caja!.totalAbonos, 800);
      expect(caja.caja!.diferencia, 200);
    });

    test('el fondo y los movimientos ajustan el esperado', () async {
      final resumen = await cajaRepo.resumenVentasDia(
        DateTime.parse('2026-03-01T10:00:00.000'),
      );

      await cajaRepo.guardarCaja(
        fecha: DateTime.parse('2026-03-01T10:00:00.000'),
        resumen: resumen,
        cantidades: {1000: 2},
        saldosCuenta: const {},
        fondoInicial: 500,
        movimientos: const [
          CajaMovimiento(
            idCaja: 0,
            tipo: TipoMovimientoCaja.ingreso,
            monto: 200,
            nota: 'Aporte',
          ),
          CajaMovimiento(
            idCaja: 0,
            tipo: TipoMovimientoCaja.retiro,
            monto: 300,
            nota: 'Retiro para depósito',
          ),
          CajaMovimiento(
            idCaja: 0,
            tipo: TipoMovimientoCaja.gasto,
            monto: 100,
            nota: 'Compra de insumos',
          ),
        ],
      );

      final caja = await cajaRepo.obtenerCaja(
        DateTime.parse('2026-03-01T10:00:00.000'),
      );

      // 1600 ventas + 500 fondo + 200 ingreso - 300 retiro - 100 gasto.
      expect(caja.caja!.fondoInicial, 500);
      expect(caja.totalIngresos, 200);
      expect(caja.totalRetiros, 300);
      expect(caja.totalGastos, 100);
      expect(caja.totalMovimientos, -200);
      expect(caja.movimientos, hasLength(3));
      expect(caja.caja!.diferencia, 2000 - 1900);
    });

    test(
      'un cierre bloqueado no se puede sobrescribir sin desbloquear',
      () async {
        final fecha = DateTime.parse('2026-03-01T10:00:00.000');
        final resumen = await cajaRepo.resumenVentasDia(fecha);

        await cajaRepo.guardarCaja(
          fecha: fecha,
          resumen: resumen,
          cantidades: {1000: 2},
          saldosCuenta: const {},
        );

        await expectLater(
          cajaRepo.guardarCaja(
            fecha: fecha,
            resumen: resumen,
            cantidades: {1000: 99},
            saldosCuenta: const {},
          ),
          throwsA(isA<StateError>()),
        );

        final bloqueada = await cajaRepo.obtenerCaja(fecha);
        expect(bloqueada.caja!.bloqueada, isTrue);
        expect(bloqueada.cantidades, {1000: 2});

        expect(await cajaRepo.desbloquearCaja(fecha), isTrue);

        await cajaRepo.guardarCaja(
          fecha: fecha,
          resumen: resumen,
          cantidades: {1000: 99},
          saldosCuenta: const {},
        );

        final editada = await cajaRepo.obtenerCaja(fecha);
        expect(editada.cantidades, {1000: 99});
        expect(editada.caja!.bloqueada, isTrue);
      },
    );

    test('las cuentas digitales eliminadas dejan de aparecer', () async {
      final id = await cuentaRepo.create(
        const CuentaDigital(nombre: 'Tarjeta', tipo: TipoCuentaDigital.tarjeta),
      );

      expect(await cuentaRepo.obtenerActivas(), hasLength(1));

      await cuentaRepo.delete(id);

      expect(await cuentaRepo.obtenerActivas(), isEmpty);
    });
  });
}

Future<int> _crearVenta({
  required VentaRepository ventaRepo,
  required int clienteId,
  required int articuloId,
  required DateTime fecha,
  required double cantidad,
}) {
  return ventaRepo.registrarNuevaVenta(
    venta: Venta(
      idCliente: clienteId,
      fecha: fecha,
      estado: VentaEstado.pendiente,
      pagado: false,
    ),
    detallesVenta: [
      DetalleVenta(
        idVenta: 0,
        idArticulo: articuloId,
        cantidad: cantidad,
        precioUnitarioVenta: 320,
      ),
    ],
  );
}
