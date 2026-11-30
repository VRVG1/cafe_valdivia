import 'package:cafe_valdivia/Pages/Clientes/cliente_detallado.dart';
import 'package:cafe_valdivia/Pages/Venta/detalle_venta_page.dart';
import 'package:cafe_valdivia/core/models/abono_venta.dart';
import 'package:cafe_valdivia/providers/Cliente/cliente_provider.dart';
import 'package:cafe_valdivia/providers/Venta/abono_provider.dart';
import 'package:cafe_valdivia/providers/Venta/venta_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const idVenta = 7;
  const idCliente = 3;

  Widget scope({required Widget child}) {
    return ProviderScope(
      overrides: [
        ventaDetalladaProvider(idVenta).overrideWith(
          (ref) async => {
            'venta': {
              'id_venta': idVenta,
              'fecha': '2026-03-01T10:00:00.000',
              'pagado': 0,
              'id_cliente': idCliente,
              'nombre_cliente': 'Ana',
              'apellido_cliente': 'Lopez',
            },
            'detalles': <dynamic>[],
            'total': '1600.00',
          },
        ),
        saldoVentaProvider(idVenta).overrideWith(
          (ref) async => {'total': 1600.0, 'abonado': 800.0, 'saldo': 800.0},
        ),
        abonosVentaProvider(idVenta).overrideWith(
          (ref) async => [
            AbonoVenta(
              id: 1,
              idVenta: idVenta,
              monto: 800,
              fecha: DateTime.parse('2026-03-01T11:00:00.000'),
              nota: 'Primer abono',
            ),
          ],
        ),
        clienteKilosProvider(idCliente).overrideWith(
          (ref) async => {
            'id_cliente': idCliente,
            'nombre': 'Ana',
            'apellido': 'Lopez',
            'telefono': '1234567890',
            'email': 'ana@test.com',
            'kilos': 5.0,
            'total': 1600.0,
          },
        ),
        cuentasPorCobrarProvider(idCliente).overrideWith(
          (ref) async => [
            {'id_venta': idVenta, 'saldo': 800.0},
          ],
        ),
      ],
      child: MaterialApp(home: child),
    );
  }

  Future<void> bombear(WidgetTester tester, Widget child) async {
    // El detalle de cliente tiene tarjetas grandes; se agranda el viewport para
    // que el test no reporte overflow de un viewport de 800x600.
    tester.view.physicalSize = const Size(1200, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(scope(child: child));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump(const Duration(seconds: 1));
  }

  testWidgets('el detalle de venta muestra estado parcial, saldo y abonos', (
    WidgetTester tester,
  ) async {
    await bombear(tester, const DetalleVentaPage(id: idVenta));

    expect(find.text('Abonado parcial'), findsOneWidget);
    expect(find.text('Saldo pendiente'), findsOneWidget);
    expect(find.text('Registrar abono'), findsOneWidget);
    expect(find.text('Liquidar saldo'), findsOneWidget);
    expect(find.textContaining('Primer abono'), findsOneWidget);
  });

  testWidgets('el detalle de cliente muestra el total por cobrar', (
    WidgetTester tester,
  ) async {
    await bombear(tester, const ClienteDetallado(clienteId: idCliente));

    expect(find.text('Por cobrar'), findsOneWidget);
    expect(find.text(r'$800.00'), findsWidgets);
  });
}
