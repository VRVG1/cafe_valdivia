import 'package:cafe_valdivia/Components/app_navigation.dart';
import 'package:cafe_valdivia/Components/appbar_chips.dart';
import 'package:cafe_valdivia/core/layout/app_layout.dart';
import 'package:cafe_valdivia/providers/navigation_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('AppLayout', () {
    test('clasifica teléfonos, tabletas y computadoras', () {
      expect(AppLayout.fromWidth(390), AppFormFactor.compact);
      expect(AppLayout.fromWidth(699), AppFormFactor.compact);
      expect(AppLayout.fromWidth(700), AppFormFactor.medium);
      expect(AppLayout.fromWidth(1024), AppFormFactor.medium);
      expect(AppLayout.fromWidth(1100), AppFormFactor.expanded);
      expect(AppLayout.fromWidth(1920), AppFormFactor.expanded);
    });

    test('solo las pantallas grandes usan navegación lateral', () {
      expect(AppFormFactor.compact.usesSideNavigation, isFalse);
      expect(AppFormFactor.medium.usesSideNavigation, isTrue);
      expect(AppFormFactor.expanded.showsNavigationLabels, isTrue);
      expect(AppFormFactor.medium.showsNavigationLabels, isFalse);
    });
  });

  testWidgets('ResponsivePageBody limita el ancho en escritorio', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    const key = Key('contenido');
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: ResponsivePageBody(
            maxWidth: 720,
            child: SizedBox(key: key, width: double.infinity),
          ),
        ),
      ),
    );

    expect(tester.getSize(find.byKey(key)).width, 720);
  });

  testWidgets('ResponsivePageBody deja el ancho completo en teléfono', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    const key = Key('contenido');
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: ResponsivePageBody(
            maxWidth: 720,
            child: SizedBox(key: key, width: double.infinity),
          ),
        ),
      ),
    );

    expect(tester.getSize(find.byKey(key)).width, 390);
  });

  testWidgets('AppbarChips oculta el menú y muestra el título en escritorio', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1400, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          home: Scaffold(
            appBar: AppbarChips(
              titulo: 'Clientes',
              showDrawer: true,
              backOption: false,
              extraFilters: const [],
            ),
            body: const SizedBox.expand(),
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.byIcon(Icons.menu_rounded), findsNothing);
    expect(find.text('Clientes'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('AppbarChips conserva el menú y oculta el título en teléfono', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          home: Scaffold(
            appBar: AppbarChips(
              titulo: 'Clientes',
              showDrawer: true,
              backOption: false,
              extraFilters: const [],
            ),
            body: const SizedBox.expand(),
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.byIcon(Icons.menu_rounded), findsOneWidget);
    expect(find.text('Clientes'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('la navegación lateral cambia de sección', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1400, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final container = ProviderContainer();
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(
          home: Scaffold(body: AppSideNavigation(extended: true)),
        ),
      ),
    );

    expect(find.text('Cafe Valdivia'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);

    await tester.tap(find.text('Compras'));
    await tester.pump();

    expect(container.read(navigationProvider), 1);
  });
}
