import 'package:cafe_valdivia/Pages/Home/almacen.dart';
import 'package:cafe_valdivia/core/models/articulo.dart';
import 'package:cafe_valdivia/core/theme/stock_nivel.dart';
import 'package:cafe_valdivia/providers/providers.dart';

import 'fake_articulo_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

Articulo _articulo(String nombre, double stock) => Articulo(
  nombre: nombre,
  tipo: ArticuloTipo.producto,
  idUnidad: 1,
  costoUnitario: 10,
  precioVenta: 20,
  stock: stock,
);

void main() {
  testWidgets('la tabla del almacen muestra solo las familias configuradas', (
    WidgetTester tester,
  ) async {
    final articulos = [
      _articulo('Bolita', 1850),
      _articulo('Bolsa Cuarto', 50),
      _articulo('Bolsa Medio', 100),
      _articulo('Bolsa Kilo', 25),
      _articulo('Cordoba', 40681),
      _articulo('Cafe cereza', 3739),
      _articulo('Cafe verde', 1293),
      _articulo('cafe molido', 5),
      _articulo('cafe tostado', 0),
      _articulo('pergamino', 0),
      // No deben aparecer: la coincidencia con la familia es por nombre
      // exacto (sin distinguir mayúsculas), no por fragmento.
      _articulo('Cafe molido medio', 15),
      _articulo('Cafe verde calidad buena', 1293),
      _articulo('Bolsas', 1717),
      _articulo('Salario', 132),
    ];

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          articulosRepositoryProvider.overrideWithValue(
            FakeArticuloRepository(articulos),
          ),
        ],
        child: const MaterialApp(
          home: Scaffold(body: SingleChildScrollView(child: Almacen())),
        ),
      ),
    );

    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    // Las familias configuradas sí aparecen.
    expect(find.text('Bolita'), findsOneWidget);
    expect(find.text('Bolsa Cuarto'), findsOneWidget);
    expect(find.text('Bolsa Medio'), findsOneWidget);
    expect(find.text('Bolsa Kilo'), findsOneWidget);
    expect(find.text('Cordoba'), findsOneWidget);
    expect(find.text('Cafe cereza'), findsOneWidget);
    expect(find.text('Cafe verde'), findsOneWidget);
    expect(find.text('cafe molido'), findsOneWidget);
    expect(find.text('cafe tostado'), findsOneWidget);
    expect(find.text('pergamino'), findsOneWidget);

    // Los nombres que no coinciden exactamente con una familia no aparecen.
    expect(find.text('Cafe molido medio'), findsNothing);
    expect(find.text('Cafe verde calidad buena'), findsNothing);
    expect(find.text('Bolsas'), findsNothing);
    expect(find.text('Salario'), findsNothing);
  });

  testWidgets(
    'el porcentaje se calcula contra el maximo manual de cada familia',
    (WidgetTester tester) async {
      final articulos = [
        _articulo('Cafe verde', 150), // 50% del maximo (300)
        _articulo('Bolita', 100), // 50% del maximo (200)
        _articulo('cafe molido', 3), // 30% -> advertencia
        _articulo('Bolsa Kilo', 5), // 10% -> critico
        _articulo('Cordoba', 0), // sin stock
      ];

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            articulosRepositoryProvider.overrideWithValue(
              FakeArticuloRepository(articulos),
            ),
          ],
          child: const MaterialApp(
            home: Scaffold(body: SingleChildScrollView(child: Almacen())),
          ),
        ),
      );

      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.text('50% · Stock normal'), findsNWidgets(2));
      expect(find.text('30% · Poco stock'), findsOneWidget);
      expect(find.text('10% · Stock crítico'), findsOneWidget);
      expect(find.text('0% · Sin stock'), findsOneWidget);
    },
  );

  testWidgets('el maximo manual manda sobre el articulo con mas stock', (
    WidgetTester tester,
  ) async {
    final articulos = [
      _articulo('Cafe verde', 90), // 30% de 300 -> poco stock
      // Tiene más stock, pero su familia también tiene un máximo mayor.
      _articulo('Bolita', 190), // 95% de 200 -> normal
    ];

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          articulosRepositoryProvider.overrideWithValue(
            FakeArticuloRepository(articulos),
          ),
        ],
        child: const MaterialApp(
          home: Scaffold(body: SingleChildScrollView(child: Almacen())),
        ),
      ),
    );

    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('95% · Stock normal'), findsOneWidget);
    expect(find.text('30% · Poco stock'), findsOneWidget);
    // Ninguno alcanza el 100% de su familia.
    expect(find.text('100% · Stock normal'), findsNothing);
  });

  testWidgets('el porcentaje se limita a 100 cuando supera el maximo', (
    WidgetTester tester,
  ) async {
    final articulos = [_articulo('Cafe verde', 12000)];

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          articulosRepositoryProvider.overrideWithValue(
            FakeArticuloRepository(articulos),
          ),
        ],
        child: const MaterialApp(
          home: Scaffold(body: SingleChildScrollView(child: Almacen())),
        ),
      ),
    );

    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('100% · Stock normal'), findsOneWidget);
    expect(find.text('4000% · Stock normal'), findsNothing);
  });

  testWidgets('los articulos sin stock van primero', (
    WidgetTester tester,
  ) async {
    final articulos = [
      _articulo('Cafe verde', 30), // 10% -> critico
      _articulo('Bolita', 20), // 10% -> critico
      _articulo('Cordoba', 0), // sin stock
      _articulo('Bolsa Kilo', 0), // sin stock
    ];

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          articulosRepositoryProvider.overrideWithValue(
            FakeArticuloRepository(articulos),
          ),
        ],
        child: const MaterialApp(
          home: Scaffold(body: SingleChildScrollView(child: Almacen())),
        ),
      ),
    );

    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    // Los dos sin stock (0%) deben estar antes que el de 10%.
    final yPosSinStock1 = tester.getTopLeft(find.text('Cordoba')).dy;
    final yPosSinStock2 = tester.getTopLeft(find.text('Bolsa Kilo')).dy;
    final yPosCritico = tester.getTopLeft(find.text('Cafe verde')).dy;

    expect(yPosSinStock1, lessThan(yPosCritico));
    expect(yPosSinStock2, lessThan(yPosCritico));
  });

  test('los niveles de stock se clasifican bien', () {
    expect(NivelStock.normal.requiereAviso, isFalse);
    expect(NivelStock.advertencia.requiereAviso, isTrue);
    expect(NivelStock.critico.requiereAviso, isTrue);
    expect(NivelStock.sinStock.requiereAviso, isTrue);
  });

  test('los niveles usan verde, amarillo y rojo', () {
    final cs = ColorScheme.fromSeed(seedColor: Colors.blue);

    expect(NivelStock.normal.colorBadge(cs), StockColores.verde);
    expect(NivelStock.advertencia.colorBadge(cs), StockColores.amarillo);
    expect(NivelStock.critico.colorBadge(cs), StockColores.rojo);
    expect(NivelStock.sinStock.colorBadge(cs), StockColores.rojoOscuro);

    // Aun en nivel normal la fila lleva tinte verde para verla de un vistazo.
    expect(NivelStock.normal.colorFila(cs), isNotNull);
  });
}
