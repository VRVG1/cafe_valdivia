import 'package:cafe_valdivia/core/models/articulo.dart';
import 'package:cafe_valdivia/core/models/cliente.dart';
import 'package:cafe_valdivia/core/models/detalle_venta.dart';
import 'package:cafe_valdivia/core/models/rango_fechas.dart';
import 'package:cafe_valdivia/core/models/receta.dart';
import 'package:cafe_valdivia/core/models/receta_detalle.dart';
import 'package:cafe_valdivia/core/models/unidad_medida.dart';
import 'package:cafe_valdivia/core/models/venta.dart';
import 'package:cafe_valdivia/repositorys/articulo_repository.dart';
import 'package:cafe_valdivia/repositorys/cliente_repository.dart';
import 'package:cafe_valdivia/repositorys/movimiento_repository.dart';
import 'package:cafe_valdivia/repositorys/receta_repository.dart';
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

  group('Utilidad con costo histórico', () {
    late DatabaseHelper dbHelper;
    late Database database;
    late ArticuloRepository articuloRepo;
    late RecetaRepository recetaRepo;
    late VentaRepository ventaRepo;
    late MovimientoRepository movimientoRepo;
    late int unidadId;
    late int insumoId;
    late int productoId;
    late int clienteId;

    final rango = const RangoFechas('1900-01-01', '2999-12-31');

    setUp(() async {
      final path = p.join(
        inMemoryDatabasePath,
        'test_rentabilidad_repository.db',
      );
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
      articuloRepo = ArticuloRepository(dbHelper, unidadRepo);
      recetaRepo = RecetaRepository(dbHelper);
      final clienteRepo = ClienteRepository(dbHelper);
      ventaRepo = VentaRepository(dbHelper, clienteRepo);
      movimientoRepo = MovimientoRepository(dbHelper);

      unidadId = await unidadRepo.create(
        const UnidadMedida(nombre: 'Kilogramos'),
      );
      insumoId = await articuloRepo.create(
        Articulo(
          nombre: 'Azúcar',
          tipo: ArticuloTipo.insumo,
          idUnidad: unidadId,
          costoUnitario: 10,
          precioVenta: 20,
          stock: 100,
        ),
      );
      productoId = await articuloRepo.create(
        Articulo(
          nombre: 'Café endulzado',
          tipo: ArticuloTipo.producto,
          idUnidad: unidadId,
          costoUnitario: 0,
          precioVenta: 50,
          stock: 100,
        ),
      );
      clienteId = await clienteRepo.create(
        const Cliente(nombre: 'Ana', apellido: 'Pérez'),
      );

      // Receta: 4 kg de azúcar para 2 unidades => costo 20 por unidad.
      final recetaId = await recetaRepo.registrarNuevaReceta(
        receta: Receta(
          idArticuloProducto: productoId,
          nombre: 'Café endulzado',
          cantidad_base: 2,
        ),
        detalles: [
          RecetaDetalle(
            idReceta: 0,
            idArticulo: insumoId,
            cantidad: 4,
            idUnidad: unidadId,
          ),
        ],
      );
      expect(recetaId, greaterThan(0));
    });

    tearDown(() async {
      await database.close();
    });

    Future<int> vender({int cantidad = 3, double precio = 50}) =>
        ventaRepo.registrarNuevaVenta(
          venta: Venta(
            idCliente: clienteId,
            fecha: DateTime(2026, 4, 15),
            pagado: true,
            estado: VentaEstado.completa,
          ),
          detallesVenta: [
            DetalleVenta(
              idVenta: 0,
              idArticulo: productoId,
              cantidad: cantidad.toDouble(),
              precioUnitarioVenta: precio,
            ),
          ],
        );

    test('guarda el costo de la receta al registrar la venta', () async {
      await vender();

      final detalles = await database.query(
        'Detalle_Venta',
        columns: ['costo_unitario_venta'],
      );
      expect(detalles.single['costo_unitario_venta'], 20.0);
    });

    test('el margen no cambia aunque suba el costo del insumo', () async {
      await vender();

      final antes = await movimientoRepo.resumenRentabilidad(rango: rango);
      expect(antes['ingreso'], 150.0);
      expect(antes['costo'], 60.0);
      expect(antes['ganancia'], 90.0);
      expect(antes['conCostoHistorico'], 1.0);

      final insumo = await articuloRepo.getById(insumoId);
      await articuloRepo.update(insumo.copyWith(costoUnitario: 25));

      final despues = await movimientoRepo.resumenRentabilidad(rango: rango);
      expect(despues['costo'], 60.0);
      expect(despues['ganancia'], 90.0);
    });

    test('usa el costo del artículo si el producto no tiene receta', () async {
      final sinRecetaId = await articuloRepo.create(
        Articulo(
          nombre: 'Agua',
          tipo: ArticuloTipo.producto,
          idUnidad: unidadId,
          costoUnitario: 7,
          precioVenta: 15,
          stock: 50,
        ),
      );
      await ventaRepo.registrarNuevaVenta(
        venta: Venta(
          idCliente: clienteId,
          fecha: DateTime(2026, 4, 16),
          pagado: true,
          estado: VentaEstado.completa,
        ),
        detallesVenta: [
          DetalleVenta(
            idVenta: 0,
            idArticulo: sinRecetaId,
            cantidad: 2,
            precioUnitarioVenta: 15,
          ),
        ],
      );

      final filas = await database.query(
        'Detalle_Venta',
        columns: ['costo_unitario_venta'],
        where: 'id_articulo = ?',
        whereArgs: [sinRecetaId],
      );
      expect(filas.single['costo_unitario_venta'], 7.0);
    });

    test('expone ingreso, costo, ganancia y margen por producto', () async {
      await vender();

      final resumen = await movimientoRepo.resumenRentabilidad(rango: rango);
      expect(resumen['ingreso'], 150.0);
      expect(resumen['costo'], 60.0);
      expect(resumen['ganancia'], 90.0);

      final productos = await movimientoRepo.rentabilidadPorProducto(
        rango: rango,
      );
      expect(productos, hasLength(1));
      expect(productos.first['nombre'], 'Café endulzado');
      expect(productos.first['cantidad'], 3.0);
      expect(productos.first['ganancia'], 90.0);
      expect(productos.first['margen_porcentaje'], 60.0);
    });

    test('ignora ventas fuera del rango', () async {
      await vender();
      final vacio = const RangoFechas('2026-05-01', '2026-05-31');

      final resumen = await movimientoRepo.resumenRentabilidad(rango: vacio);
      expect(resumen['ingreso'], 0.0);
      expect(resumen['lineas'], 0.0);
    });
  });
}
