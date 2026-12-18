import 'package:cafe_valdivia/Pages/Home/almacen.dart';
import 'package:cafe_valdivia/core/models/articulo.dart';
import 'package:cafe_valdivia/providers/providers.dart';

import 'fake_articulo_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

Articulo _insumo(String nombre, double stock, {double minimo = 0}) => Articulo(
  nombre: nombre,
  tipo: ArticuloTipo.insumo,
  idUnidad: 1,
  costoUnitario: 10,
  precioVenta: 20,
  stock: stock,
  stockMinimo: minimo,
);

Widget _almacenCon(List<Articulo> articulos) => ProviderScope(
  overrides: [
    articulosRepositoryProvider.overrideWithValue(
      FakeArticuloRepository(articulos),
    ),
  ],
  child: const MaterialApp(
    home: Scaffold(body: SingleChildScrollView(child: Almacen())),
  ),
);

void main() {
  testWidgets('agrega insumos por debajo de su stock mínimo', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      _almacenCon([
        _insumo('Azúcar', 15, minimo: 20),
        _insumo('Canela', 5, minimo: 20),
        // Con stock suficiente no debe aparecer.
        _insumo('Sal', 100, minimo: 20),
      ]),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('Azúcar'), findsOneWidget);
    expect(find.text('Mín 20 · Poco stock'), findsOneWidget);
    expect(find.text('Canela'), findsOneWidget);
    expect(find.text('Mín 20 · Stock crítico'), findsOneWidget);
    expect(find.text('Sal'), findsNothing);
  });

  testWidgets('agrega insumos sin stock aunque no tengan mínimo', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_almacenCon([_insumo('Filtros', 0)]));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('Filtros'), findsOneWidget);
    expect(find.text('Mín 0 · Sin stock'), findsOneWidget);
  });

  testWidgets('no duplica un artículo que ya está en una familia', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_almacenCon([_insumo('Cordoba', 0, minimo: 5)]));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('Cordoba'), findsOneWidget);
    expect(find.text('0% · Sin stock'), findsOneWidget);
    expect(find.text('Mín 5 · Sin stock'), findsNothing);
  });

  testWidgets('muestra primero los avisos más graves', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      _almacenCon([
        _insumo('Azúcar', 15, minimo: 20),
        _insumo('Canela', 5, minimo: 20),
        _insumo('Filtros', 0),
      ]),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    final ySinStock = tester.getTopLeft(find.text('Filtros')).dy;
    final yCritico = tester.getTopLeft(find.text('Canela')).dy;
    final yAdvertencia = tester.getTopLeft(find.text('Azúcar')).dy;

    expect(ySinStock, lessThan(yCritico));
    expect(yCritico, lessThan(yAdvertencia));
  });
}
