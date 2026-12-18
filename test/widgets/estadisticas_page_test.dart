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

  Future<void> abrirPagina(
    WidgetTester tester, {
    List<Map<String, dynamic>>? historico,
    double unidadesAnio = 0,
    double unidadesHistorico = 0,
  }) async {
    await tester.pumpWidget(
      scopeEstadisticas(
        semana: semana,
        mes: mes,
        historico: historico,
        unidadesAnio: unidadesAnio,
        unidadesHistorico: unidadesHistorico,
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

  testWidgets('año muestra las unidades vendidas del rango anual', (
    WidgetTester tester,
  ) async {
    await abrirPagina(tester, unidadesAnio: 12);
    await tester.tap(find.text('Año'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump(const Duration(seconds: 2));

    expect(find.text('12'), findsOneWidget);
  });

  testWidgets('histórico agrupa la gráfica por año', (
    WidgetTester tester,
  ) async {
    final historico = [
      {
        'anio': 2025,
        'mes': 4,
        'nombre_mes': 'Abr 2025',
        'num_ventas': 1,
        'total_ventas': 100.0,
        'num_compras': 1,
        'total_compras': 40.0,
      },
      {
        'anio': 2025,
        'mes': 5,
        'nombre_mes': 'May 2025',
        'num_ventas': 2,
        'total_ventas': 200.0,
        'num_compras': 1,
        'total_compras': 60.0,
      },
      {
        'anio': 2026,
        'mes': 1,
        'nombre_mes': 'Ene 2026',
        'num_ventas': 3,
        'total_ventas': 300.0,
        'num_compras': 2,
        'total_compras': 80.0,
      },
    ];

    await abrirPagina(tester, historico: historico, unidadesHistorico: 9);
    await tester.tap(find.text('Histórico'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump(const Duration(seconds: 2));

    expect(find.text('VENTAS Y COMPRAS POR AÑO'), findsOneWidget);
    expect(find.text('2025'), findsOneWidget);
    expect(find.text('2026'), findsOneWidget);
    expect(find.text('Abr 2025'), findsNothing);
    expect(find.text('9'), findsOneWidget);
    // 600 de ventas − 180 de compras = 420.
    expect(find.text(r'$420.00'), findsWidgets);
  });

  testWidgets('muestra la utilidad calculada con el costo de la venta', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      scopeEstadisticas(
        semana: semana,
        mes: mes,
        rentabilidad: {
          'ingreso': 200.0,
          'costo': 120.0,
          'ganancia': 80.0,
          'conCostoHistorico': 1.0,
          'lineas': 1.0,
        },
        margenProductos: [
          {
            'nombre': 'Cafe Claro',
            'cantidad': 2.0,
            'ganancia': 80.0,
            'margen_porcentaje': 40.0,
          },
        ],
        child: const MaterialApp(
          home: EstadisticasPage(foco: TipoMovimiento.ventas),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    await irAlFinal(tester);

    expect(find.text('UTILIDAD REAL POR PRODUCTO'), findsOneWidget);
    expect(find.text('Costo de lo vendido'), findsOneWidget);
    expect(find.text(r'$120.00'), findsWidgets);
    expect(find.text('Ganancia bruta'), findsOneWidget);
    expect(find.text('Margen sobre ventas'), findsOneWidget);
    expect(find.text('40.00%'), findsWidgets);
    expect(
      find.text('Calculado con el costo guardado al vender'),
      findsOneWidget,
    );
    expect(find.text('Cafe Claro (2)'), findsOneWidget);
  });
}
