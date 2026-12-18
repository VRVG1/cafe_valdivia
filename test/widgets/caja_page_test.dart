import 'package:cafe_valdivia/Pages/Caja/caja_page.dart';
import 'package:cafe_valdivia/core/models/caja.dart';
import 'package:cafe_valdivia/core/models/cuenta_digital.dart';
import 'package:cafe_valdivia/core/utils/format_currency.dart';
import 'package:cafe_valdivia/providers/Caja/caja_providers.dart';
import 'package:cafe_valdivia/repositorys/caja_repository.dart';
import 'package:cafe_valdivia/repositorys/cuenta_digital_repository.dart';
import 'package:cafe_valdivia/services/db_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting('es');
  });

  Widget app({double totalVentas = 2000}) {
    return ProviderScope(
      overrides: [
        cajaRepositoryProvider.overrideWithValue(
          _FakeCajaRepository(totalVentas: totalVentas),
        ),
        cuentaDigitalRepositoryProvider.overrideWithValue(
          _FakeCuentaDigitalRepository(),
        ),
      ],
      child: MaterialApp(home: CajaPage(fechaInicial: DateTime(2026, 3, 1))),
    );
  }

  testWidgets('en teléfono muestra el botón para abrir el menú', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(app());
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.menu_rounded), findsOneWidget);

    await tester.tap(find.byIcon(Icons.menu_rounded));
    await tester.pumpAndSettle();

    expect(find.byType(NavigationDrawer), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
  });

  testWidgets('en escritorio no muestra el botón del menú', (tester) async {
    tester.view.physicalSize = const Size(1200, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(app());
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.menu_rounded), findsNothing);
  });

  testWidgets('muestra las denominaciones y la caja cuadrada', (tester) async {
    tester.view.physicalSize = const Size(1000, 3000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(app());
    await tester.pumpAndSettle();

    expect(find.text('Efectivo'), findsOneWidget);
    expect(find.text('Cuentas digitales'), findsWidgets);
    expect(find.text('Validación de caja'), findsOneWidget);

    for (final denominacion in denominacionesCaja) {
      expect(find.text(moneda(denominacion)), findsWidgets);
    }

    // El campo de 1000 es el primero de la tabla de denominaciones.
    await tester.enterText(find.byKey(const Key('caja_cantidad_1000')), '2');
    await tester.pump();

    expect(find.text('Caja cuadrada'), findsOneWidget);
    expect(find.text('Dinero de menos'), findsNothing);
  });

  testWidgets('marca en rojo cuando falta dinero', (tester) async {
    tester.view.physicalSize = const Size(1000, 3000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(app());
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const Key('caja_cantidad_1000')), '1');
    await tester.pump();

    expect(find.text('Dinero de menos'), findsOneWidget);
    expect(find.textContaining('Faltan'), findsOneWidget);
  });

  testWidgets('el fondo de caja se suma al valor esperado', (tester) async {
    tester.view.physicalSize = const Size(1000, 3000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(app());
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const Key('caja_fondo_inicial')), '500');
    await tester.pump();

    expect(find.text('Dinero de menos'), findsOneWidget);
    expect(find.textContaining('Faltan'), findsOneWidget);
  });
}

class _FakeCajaRepository extends CajaRepository {
  _FakeCajaRepository({required this.totalVentas}) : super(DatabaseHelper());

  final double totalVentas;

  @override
  Future<ResumenVentasDia> resumenVentasDia(DateTime fecha) async {
    return ResumenVentasDia(numVentas: 1, totalVentas: totalVentas);
  }

  @override
  Future<CajaCompleta> obtenerCaja(DateTime fecha) async {
    return const CajaCompleta();
  }

  @override
  Future<int> guardarCaja({
    required DateTime fecha,
    required ResumenVentasDia resumen,
    required Map<int, int> cantidades,
    required Map<int, double> saldosCuenta,
    double fondoInicial = 0,
    List<CajaMovimiento> movimientos = const [],
    BaseValidacionCaja baseValidacion = BaseValidacionCaja.ventas,
    String? notas,
    String? motivoDiferencia,
  }) async {
    return 1;
  }

  @override
  Future<bool> desbloquearCaja(DateTime fecha) async => true;

  @override
  Future<List<Caja>> historial({int limite = 60}) async => const [];
}

class _FakeCuentaDigitalRepository extends CuentaDigitalRepository {
  _FakeCuentaDigitalRepository() : super(DatabaseHelper());

  @override
  Future<List<CuentaDigital>> obtenerActivas() async => const [];
}
