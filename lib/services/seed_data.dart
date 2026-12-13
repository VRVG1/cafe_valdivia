import 'package:cafe_valdivia/services/db_helper.dart';
import 'package:cafe_valdivia/services/seed_data_articulos.dart';
import 'package:cafe_valdivia/services/seed_data_clientes.dart';
import 'package:cafe_valdivia/services/seed_data_compras.dart';
import 'package:cafe_valdivia/services/seed_data_proveedores.dart';
import 'package:cafe_valdivia/services/seed_data_ventas.dart';

Future<void> seedDatabase() async {
  final db = DatabaseHelper();

  final existing = await db.query('Unidad_Medida');
  if (existing.isNotEmpty) return;

  await db.transaction((txn) async {
    // ============================================================
    // 1. UNIDADES DE MEDIDA
    // ============================================================
    final qId = <int>[];
    for (final nombre in ['KG', 'Pieza', 'Gas', 'Monetario']) {
      qId.add(await txn.insert('Unidad_Medida', {'nombre': nombre}));
    }
    final [kg, pieza, gas, monetario] = qId;

    // ============================================================
    // 2. CLIENTES
    // ============================================================
    final clientes = clientesIniciales();
    final cId = <int>[];
    for (final c in clientes) {
      cId.add(await txn.insert('Cliente', c));
    }
    // ============================================================
    // 3. PROVEEDORES
    // ============================================================
    final proveedores = proveedoresIniciales();
    final pId = <int>[];
    for (final p in proveedores) {
      pId.add(await txn.insert('Proveedor', p));
    }
    final proveedorIdPorNombre = <String, int>{
      for (var i = 0; i < proveedores.length; i++)
        proveedores[i]['nombre'] as String: pId[i],
    };
    // ============================================================
    // 4. ARTÍCULOS
    // ============================================================
    final articulos = articulosIniciales(
      idUnidadKg: kg,
      idUnidadPieza: pieza,
      idUnidadGas: gas,
      idUnidadMonetario: monetario,
    );
    final aId = <int>[];
    for (final a in articulos) {
      aId.add(await txn.insert('Articulo', a));
    }
    // articulos Inicio
    final articuloIdPorNombre = <String, int>{
      for (var i = 0; i < articulos.length; i++)
        articulos[i]['nombre'] as String: aId[i],
    };

    // ============================================================
    // 6. COMPRAS
    // ============================================================
    for (final compra in comprasIniciales()) {
      final idProveedor = proveedorIdPorNombre[compra.proveedor];
      if (idProveedor == null) {
        throw StateError(
          'Proveedor desconocido en comprasIniciales(): ${compra.proveedor}',
        );
      }
      final idCompra = await txn.insert('Compra', {
        'id_proveedor': idProveedor,
        'fecha': compra.fecha,
        'detalles': compra.detalles,
        'pagado': compra.pagado ? 1 : 0,
      });
      for (final detalle in compra.detallesCompra) {
        final idArticulo = articuloIdPorNombre[detalle.articulo];
        if (idArticulo == null) {
          throw StateError(
            'Artículo desconocido en comprasIniciales(): ${detalle.articulo}',
          );
        }
        await txn.insert('Detalle_Compra', {
          'id_compra': idCompra,
          'id_articulo': idArticulo,
          'cantidad': detalle.cantidad,
          'precio_unitario_compra': detalle.precioUnitarioCompra,
        });
      }
    }

    // ============================================================
    // 7. VENTAS
    // ============================================================

    final clienteIndicePorNombre = clientesIndicePorNombreCompleto();
    for (final venta in ventasIniciales()) {
      final indiceCliente = clienteIndicePorNombre[venta.cliente];
      if (indiceCliente == null) {
        throw StateError(
          'Cliente desconocido en ventasIniciales(): ${venta.cliente}',
        );
      }
      final idVenta = await txn.insert('Venta', {
        'id_cliente': cId[indiceCliente],
        'fecha': venta.fecha,
        'detalles': venta.detalles,
        'pagado': venta.pagado ? 1 : 0,
        'estado': venta.estado,
      });
      var totalVenta = 0.0;
      for (final detalle in venta.detallesVenta) {
        final idArticulo = articuloIdPorNombre[detalle.articulo];
        if (idArticulo == null) {
          throw StateError(
            'Artículo desconocido en ventasIniciales(): ${detalle.articulo}',
          );
        }
        await txn.insert('Detalle_Venta', {
          'id_venta': idVenta,
          'id_articulo': idArticulo,
          'cantidad': detalle.cantidad,
          'precio_unitario_venta': detalle.precioUnitarioVenta,
        });
        totalVenta += detalle.cantidad * detalle.precioUnitarioVenta;
      }
      // Las ventas marcadas como pagadas se siembran liquidadas (saldo 0).
      if (venta.pagado && totalVenta > 0) {
        await txn.insert('Abono_Venta', {
          'id_venta': idVenta,
          'monto': totalVenta,
          'fecha': venta.fecha,
          'nota': 'Liquidación de saldo (seed)',
        });
      }
    }

    // // ============================================================
    // // 8. ORDEN DE PRODUCCIÓN
    // // ============================================================
    // final ordenesProduccion = [
    //   {
    //     'id_receta': idRecCafeMolido,
    //     'cantidad_producida': 15.0,
    //     'fecha': '2025-01-05T08:00:00.000',
    //     'costo_total_produccion': 420.0,
    //     'notas': 'Producción inicio de año',
    //   },
    //   {
    //     'id_receta': idRecCapuchino,
    //     'cantidad_producida': 50.0,
    //     'fecha': '2025-02-12T10:30:00.000',
    //     'costo_total_produccion': 750.0,
    //     'notas': 'Pedido grande febrero',
    //   },
    //   {
    //     'id_receta': idRecCafeMolido,
    //     'cantidad_producida': 20.0,
    //     'fecha': '2025-03-01T07:00:00.000',
    //     'costo_total_produccion': 560.0,
    //     'notas': 'Primera producción marzo',
    //   },
    //   {
    //     'id_receta': idRecCafeMolido,
    //     'cantidad_producida': 30.0,
    //     'fecha': '2025-04-18T14:00:00.000',
    //     'costo_total_produccion': 840.0,
    //     'notas': 'Producción tarde abril',
    //   },
    //   {
    //     'id_receta': idRecCapuchino,
    //     'cantidad_producida': 25.0,
    //     'fecha': '2025-05-22T09:15:00.000',
    //     'costo_total_produccion': 375.0,
    //     'notas': 'Capuchinos para evento',
    //   },
    //   {
    //     'id_receta': idRecCafeMolido,
    //     'cantidad_producida': 40.0,
    //     'fecha': '2025-06-10T11:00:00.000',
    //     'costo_total_produccion': 1120.0,
    //     'notas': 'Producción semanal junio',
    //   },
    //   {
    //     'id_receta': idRecCafeMolido,
    //     'cantidad_producida': 10.0,
    //     'fecha': '2025-07-03T16:45:00.000',
    //     'costo_total_produccion': 280.0,
    //     'notas': 'Producción pequeña julio',
    //   },
    //   {
    //     'id_receta': idRecCapuchino,
    //     'cantidad_producida': 60.0,
    //     'fecha': '2025-08-15T08:30:00.000',
    //     'costo_total_produccion': 900.0,
    //     'notas': 'Pedido grande agosto',
    //   },
    //   {
    //     'id_receta': idRecCafeMolido,
    //     'cantidad_producida': 18.0,
    //     'fecha': '2025-09-20T12:00:00.000',
    //     'costo_total_produccion': 504.0,
    //     'notas': 'Producción mediodía septiembre',
    //   },
    //   {
    //     'id_receta': idRecCafeMolido,
    //     'cantidad_producida': 25.0,
    //     'fecha': '2025-10-08T07:30:00.000',
    //     'costo_total_produccion': 700.0,
    //     'notas': 'Producción octubre',
    //   },
    //   {
    //     'id_receta': idRecCapuchino,
    //     'cantidad_producida': 35.0,
    //     'fecha': '2025-11-14T13:00:00.000',
    //     'costo_total_produccion': 525.0,
    //     'notas': 'Capuchinos noviembre',
    //   },
    //   {
    //     'id_receta': idRecCafeMolido,
    //     'cantidad_producida': 50.0,
    //     'fecha': '2025-12-20T09:00:00.000',
    //     'costo_total_produccion': 1400.0,
    //     'notas': 'Producción fin de año',
    //   },
    //   {
    //     'id_receta': idRecCafeMolido,
    //     'cantidad_producida': 12.0,
    //     'fecha': '2026-01-07T08:15:00.000',
    //     'costo_total_produccion': 336.0,
    //     'notas': 'Primera semana enero',
    //   },
    //   {
    //     'id_receta': idRecCapuchino,
    //     'cantidad_producida': 45.0,
    //     'fecha': '2026-02-14T10:00:00.000',
    //     'costo_total_produccion': 675.0,
    //     'notas': 'Día San Valentín',
    //   },
    //   {
    //     'id_receta': idRecCafeMolido,
    //     'cantidad_producida': 22.0,
    //     'fecha': '2026-03-25T15:30:00.000',
    //     'costo_total_produccion': 616.0,
    //     'notas': 'Producción tarde marzo',
    //   },
    //   {
    //     'id_receta': idRecCafeMolido,
    //     'cantidad_producida': 35.0,
    //     'fecha': '2026-04-10T07:00:00.000',
    //     'costo_total_produccion': 980.0,
    //     'notas': 'Producción abril',
    //   },
    //   {
    //     'id_receta': idRecCapuchino,
    //     'cantidad_producida': 20.0,
    //     'fecha': '2026-05-05T11:45:00.000',
    //     'costo_total_produccion': 300.0,
    //     'notas': 'Capuchinos mayo',
    //   },
    //   {
    //     'id_receta': idRecCafeMolido,
    //     'cantidad_producida': 15.0,
    //     'fecha': '2026-06-08T08:00:00.000',
    //     'costo_total_produccion': 420.0,
    //     'notas': 'Producción semanal',
    //   },
    //   {
    //     'id_receta': idRecCafeMolido,
    //     'cantidad_producida': 28.0,
    //     'fecha': '2026-06-20T14:15:00.000',
    //     'costo_total_produccion': 784.0,
    //     'notas': 'Producción junio extra',
    //   },
    //   {
    //     'id_receta': idRecCapuchino,
    //     'cantidad_producida': 40.0,
    //     'fecha': '2026-07-02T09:30:00.000',
    //     'costo_total_produccion': 600.0,
    //     'notas': 'Capuchinos julio',
    //   },
    //   {
    //     'id_receta': idRecCafeMolido,
    //     'cantidad_producida': 16.0,
    //     'fecha': '2026-07-09T16:00:00.000',
    //     'costo_total_produccion': 448.0,
    //     'notas': 'Producción tarde julio',
    //   },
    // ];
    // for (final op in ordenesProduccion) {
    //   await txn.insert('Orden_Produccion', op);
    // }
  });
}
