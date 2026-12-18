import 'package:cafe_valdivia/core/models/rango_fechas.dart';
import 'package:cafe_valdivia/core/utils/meses.dart';
import 'package:cafe_valdivia/core/utils/rango_fechas_util.dart';
import 'package:cafe_valdivia/providers/Compra/compra_notifier.dart';
import 'package:cafe_valdivia/providers/Movimiento/estadisticas_provider.dart';
import 'package:cafe_valdivia/providers/Movimiento/movimiento_notifier.dart';
import 'package:cafe_valdivia/providers/Venta/venta_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Árbol de providers con datos fijos, sin abrir la base de datos.
Widget scopeEstadisticas({
  required RangoFechas semana,
  required RangoFechas mes,
  int? anio,
  List<Map<String, dynamic>>? historico,
  double unidadesAnio = 0,
  double unidadesHistorico = 0,
  Map<String, double>? rentabilidad,
  List<Map<String, dynamic>>? margenProductos,
  required Widget child,
}) {
  final anioTarget = anio ?? DateTime.now().year;
  final mensual = <Map<String, dynamic>>[
    for (var numero = 1; numero <= 12; numero++)
      {
        'periodo': '$anioTarget-${numero.toString().padLeft(2, '0')}',
        'anio': anioTarget,
        'mes': numero,
        'nombre_mes': nombreMesCorto(numero),
        'num_ventas': 0,
        'total_ventas': 0.0,
        'num_compras': 0,
        'total_compras': 0.0,
      },
  ];

  return ProviderScope(
    overrides: [
      ventasPorDiaProvider(semana).overrideWith(
        (ref) async => [
          {
            'dia': 'Lunes',
            'orden': 1,
            'fecha': semana.fechaInicio,
            'num_ventas': 2,
            'total_cantidad': 3.0,
            'total_venta': 200.0,
          },
        ],
      ),
      comprasPorDiaProvider(semana).overrideWith(
        (ref) async => [
          {
            'dia': 'Lunes',
            'orden': 1,
            'fecha': semana.fechaInicio,
            'num_compras': 1,
            'total_cantidad': 2.0,
            'total_compra': 50.0,
          },
        ],
      ),
      ventasPorDiaProvider(mes).overrideWith(
        (ref) async => [
          {
            'dia': 'Lunes',
            'orden': 1,
            'fecha': mes.fechaInicio,
            'num_ventas': 4,
            'total_cantidad': 6.0,
            'total_venta': 500.0,
          },
        ],
      ),
      comprasPorDiaProvider(mes).overrideWith(
        (ref) async => [
          {
            'dia': 'Lunes',
            'orden': 1,
            'fecha': mes.fechaInicio,
            'num_compras': 2,
            'total_cantidad': 4.0,
            'total_compra': 100.0,
          },
        ],
      ),
      movimientoMensualProvider(
        anioTarget,
      ).overrideWith((ref) async => mensual),
      movimientoHistoricoProvider.overrideWith(
        (ref) async => historico ?? <Map<String, dynamic>>[],
      ),
      unidadesVendidasProvider(
        RangoFechasUtil.anio(anioTarget),
      ).overrideWith((ref) async => unidadesAnio),
      unidadesVendidasProvider(
        RangoFechasUtil.historico,
      ).overrideWith((ref) async => unidadesHistorico),
      topProductosProvider(
        RangoFechasUtil.anio(anioTarget),
      ).overrideWith((ref) async => <Map<String, dynamic>>[]),
      topClientesProvider(
        RangoFechasUtil.anio(anioTarget),
      ).overrideWith((ref) async => <Map<String, dynamic>>[]),
      topProductosProvider(
        RangoFechasUtil.historico,
      ).overrideWith((ref) async => <Map<String, dynamic>>[]),
      topClientesProvider(
        RangoFechasUtil.historico,
      ).overrideWith((ref) async => <Map<String, dynamic>>[]),
      topProductosProvider(semana).overrideWith(
        (ref) async => [
          {
            'nombre': 'Cafe Claro',
            'cantidad': 3.0,
            'num_ventas': 2,
            'total': 200.0,
          },
        ],
      ),
      topClientesProvider(semana).overrideWith(
        (ref) async => [
          {'nombre': 'Ana Perez', 'num_ventas': 2, 'total': 200.0},
        ],
      ),
      topProductosProvider(mes).overrideWith(
        (ref) async => [
          {
            'nombre': 'Cafe Oscuro',
            'cantidad': 6.0,
            'num_ventas': 4,
            'total': 500.0,
          },
        ],
      ),
      topClientesProvider(mes).overrideWith(
        (ref) async => [
          {'nombre': 'Luis Lopez', 'num_ventas': 4, 'total': 500.0},
        ],
      ),
      for (final rango in {
        semana,
        mes,
        RangoFechasUtil.anio(anioTarget),
        RangoFechasUtil.historico,
      })
        resumenRentabilidadProvider(
          rango,
        ).overrideWith((ref) async => rentabilidad ?? <String, double>{}),
      for (final rango in {
        semana,
        mes,
        RangoFechasUtil.anio(anioTarget),
        RangoFechasUtil.historico,
      })
        rentabilidadPorProductoProvider(rango).overrideWith(
          (ref) async => margenProductos ?? <Map<String, dynamic>>[],
        ),
    ],
    // fl_chart genera nodos de semántica que, durante animaciones y cambios
    // de scroll, disparan asserts de `parentDataDirty` en modo debug. Estos
    // tests validan el árbol de widgets, no la semántica, así que la excluimos.
    child: ExcludeSemantics(child: child),
  );
}
