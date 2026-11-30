import 'package:cafe_valdivia/Pages/Home/estadisticas_page.dart';
import 'package:cafe_valdivia/core/models/tipo_movimiento.dart';
import 'package:cafe_valdivia/core/utils/rango_fechas_util.dart';
import 'package:cafe_valdivia/core/utils/semana_actual.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'estadisticas_overrides.dart';

void main() {
  final semana = rangoSemanaActual();
  final mes = RangoFechasUtil.mes(DateTime.now());

  Future<void> abrirPagina(WidgetTester tester) async {
    await tester.pumpWidget(
      scopeEstadisticas(
        semana: semana,
        mes: mes,
        child: const MaterialApp(
          home: EstadisticasPage(foco: TipoMovimiento.ventas),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump(const Duration(seconds: 2));
  }

  /// El ListView construye sus hijos de forma diferida: los rankings quedan
  /// fuera del viewport. Se salta al final usando el controlador del scroll
  /// (en vez de un drag) para no interferir con los gestos de las gráficas.
  Future<void> irAlFinal(WidgetTester tester) async {
    final scrollable = tester.widget<Scrollable>(find.byType(Scrollable).first);
    final controller = scrollable.controller;
    if (controller != null) {
      controller.jumpTo(controller.position.maxScrollExtent);
    }
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
  }

  testWidgets('muestra totales, ganancia y estadísticas de la semana', (
    WidgetTester tester,
  ) async {
    await abrirPagina(tester);

    expect(find.text('Resumen económico'), findsOneWidget);
    expect(find.text('Total ventas'), findsOneWidget);
    expect(find.text('Total compras'), findsOneWidget);
    expect(find.text('Dinero ganado'), findsOneWidget);
    expect(find.text(r'$200.00'), findsWidgets);
    expect(find.text(r'$50.00'), findsWidgets);
    // 200 de ventas − 50 de compras.
    expect(find.text(r'$150.00'), findsWidgets);
    expect(find.text('Ticket promedio de venta'), findsOneWidget);

    await irAlFinal(tester);
    expect(find.text('Cafe Claro'), findsOneWidget);
    expect(find.text('Ana Perez'), findsOneWidget);
  });

  testWidgets('el selector de periodo recalcula los totales', (
    WidgetTester tester,
  ) async {
    await abrirPagina(tester);

    await tester.tap(find.text('Mes'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump(const Duration(seconds: 2));

    expect(find.text(r'$500.00'), findsWidgets);
    expect(find.text(r'$100.00'), findsWidgets);

    await irAlFinal(tester);
    expect(find.text('Cafe Oscuro'), findsOneWidget);
    expect(find.text('Luis Lopez'), findsOneWidget);
  });
}
