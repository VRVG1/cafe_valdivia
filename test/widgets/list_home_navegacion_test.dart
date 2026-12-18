import 'package:cafe_valdivia/Pages/Home/estadisticas_page.dart';
import 'package:cafe_valdivia/Pages/Home/listHome.dart';
import 'package:cafe_valdivia/core/models/tipo_movimiento.dart';
import 'package:cafe_valdivia/core/utils/rango_fechas_util.dart';
import 'package:cafe_valdivia/core/utils/semana_actual.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'estadisticas_overrides.dart';

void main() {
  final semana = rangoSemanaActual();
  final mes = RangoFechasUtil.mes(DateTime.now());

  Future<void> abrirHome(WidgetTester tester) async {
    await tester.pumpWidget(
      scopeEstadisticas(
        semana: semana,
        mes: mes,
        child: const MaterialApp(home: Scaffold(body: Listhome())),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump(const Duration(seconds: 2));
  }

  /// La transición de ruta y las animaciones de fl_chart hacen que
  /// `pumpAndSettle` dispare asserts de semántica en modo debug. Con pumps
  /// escalonados alcanzamos el mismo estado sin esperar a que animen.
  Future<void> pumpsDeTransicion(WidgetTester tester) async {
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump(const Duration(seconds: 1));
  }

  testWidgets('la carta de ventas abre el resumen con foco en ventas', (
    WidgetTester tester,
  ) async {
    await abrirHome(tester);

    expect(find.text('Ventas de la semana'), findsOneWidget);
    await tester.tap(find.text('Ventas de la semana'));
    await pumpsDeTransicion(tester);

    expect(find.byType(EstadisticasPage), findsOneWidget);
    final pagina = tester.widget<EstadisticasPage>(
      find.byType(EstadisticasPage),
    );
    expect(pagina.foco, TipoMovimiento.ventas);
  });

  testWidgets('la carta de compras abre el resumen con foco en compras', (
    WidgetTester tester,
  ) async {
    await abrirHome(tester);

    // El primer "Compras" es el título de la carta; el segundo es la leyenda
    // de la gráfica mensual que aparece debajo.
    await tester.tap(find.text('Compras').first);
    await pumpsDeTransicion(tester);

    expect(find.byType(EstadisticasPage), findsOneWidget);
    final pagina = tester.widget<EstadisticasPage>(
      find.byType(EstadisticasPage),
    );
    expect(pagina.foco, TipoMovimiento.compras);
  });
}
