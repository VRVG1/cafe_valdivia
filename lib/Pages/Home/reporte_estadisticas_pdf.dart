import 'dart:typed_data';

import 'package:cafe_valdivia/core/utils/format_currency.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

/// Genera un reporte PDF imprimible de estadísticas para un periodo.
Future<Uint8List> generarReporteEstadisticasPdf({
  required String tituloPeriodo,
  required String subtituloPeriodo,
  required double totalVentas,
  required double totalCompras,
  required double ganancia,
  required int numVentas,
  required int numCompras,
  required double unidadesVendidas,
  required List<Map<String, dynamic>> topProductos,
  required List<Map<String, dynamic>> topClientes,
  required List<List<String>> detalleFilas,
  required List<String> detalleHeaders,
  required String detalleTitulo,
  Map<String, double>? resumenRentabilidad,
  List<Map<String, dynamic>>? rentabilidadProductos,
}) async {
  final doc = pw.Document();
  final generado = DateFormat("dd/MM/yyyy HH:mm").format(DateTime.now());
  String money(num value) => moneda(value);

  pw.Widget kv(String k, String v, {bool bold = false, PdfColor? color}) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 2),
      child: pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Expanded(
            flex: 3,
            child: pw.Text(k, style: const pw.TextStyle(fontSize: 10)),
          ),
          pw.Expanded(
            flex: 2,
            child: pw.Text(
              v,
              textAlign: pw.TextAlign.right,
              style: pw.TextStyle(
                fontSize: 10,
                fontWeight: bold ? pw.FontWeight.bold : pw.FontWeight.normal,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }

  pw.Widget section(String title) => pw.Padding(
    padding: const pw.EdgeInsets.only(top: 10, bottom: 4),
    child: pw.Text(
      title,
      style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold),
    ),
  );

  List<List<String>> topRows(
    List<Map<String, dynamic>> items, {
    bool producto = true,
  }) {
    return [
      for (final item in items)
        [
          (item['nombre'] ?? '').toString(),
          producto
              ? '${_num(item['cantidad'])} uds · ${_num(item['num_ventas']).toInt()} ventas'
              : '${_num(item['num_ventas']).toInt()} ventas',
          money(_num(item['total'])),
        ],
    ];
  }

  final productoRows = topRows(topProductos, producto: true);
  final clienteRows = topRows(topClientes, producto: false);

  doc.addPage(
    pw.MultiPage(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.all(28),
      build: (context) => [
        pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  'Cafe Valdivia',
                  style: pw.TextStyle(
                    fontSize: 18,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.SizedBox(height: 2),
                pw.Text(
                  'Reporte de estadísticas',
                  style: const pw.TextStyle(fontSize: 12),
                ),
              ],
            ),
            pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.end,
              children: [
                pw.Text(
                  tituloPeriodo,
                  style: pw.TextStyle(
                    fontSize: 10,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.Text(
                  subtituloPeriodo,
                  style: const pw.TextStyle(
                    fontSize: 9,
                    color: PdfColors.grey700,
                  ),
                ),
                pw.Text(
                  'Generado: $generado',
                  style: const pw.TextStyle(
                    fontSize: 9,
                    color: PdfColors.grey700,
                  ),
                ),
              ],
            ),
          ],
        ),
        pw.SizedBox(height: 8),
        pw.Divider(),
        section('Resumen del periodo'),
        kv('Total ventas', money(totalVentas), bold: true),
        kv('Total compras', money(totalCompras), bold: true),
        kv(
          'Ganancia (ventas - compras)',
          money(ganancia),
          bold: true,
          color: ganancia < 0 ? PdfColors.red800 : PdfColors.green800,
        ),
        pw.Divider(),
        kv('Número de ventas', '$numVentas'),
        kv('Número de compras', '$numCompras'),
        kv('Unidades vendidas', _formatearCantidad(unidadesVendidas)),
        kv(
          'Ticket promedio (venta)',
          numVentas > 0 ? money(totalVentas / numVentas) : money(0),
        ),
        if (resumenRentabilidad != null &&
            (resumenRentabilidad['lineas'] ?? 0) > 0) ...[
          pw.Divider(),
          section('Utilidad real (costo de lo vendido)'),
          kv('Ingreso', money(resumenRentabilidad['ingreso'] ?? 0)),
          kv('Costo de lo vendido', money(resumenRentabilidad['costo'] ?? 0)),
          kv(
            'Ganancia bruta',
            money(resumenRentabilidad['ganancia'] ?? 0),
            bold: true,
            color: (resumenRentabilidad['ganancia'] ?? 0) < 0
                ? PdfColors.red800
                : PdfColors.green800,
          ),
          kv(
            'Margen sobre ventas',
            (resumenRentabilidad['ingreso'] ?? 0) > 0
                ? '${(((resumenRentabilidad['ganancia'] ?? 0) * 100) / (resumenRentabilidad['ingreso'] ?? 1)).toStringAsFixed(2)}%'
                : '0.00%',
          ),
          if (rentabilidadProductos != null && rentabilidadProductos.isNotEmpty)
            pw.TableHelper.fromTextArray(
              headers: const ['Producto', 'Cant.', 'Ganancia', 'Margen'],
              data: [
                for (final fila in rentabilidadProductos)
                  [
                    '${fila['nombre'] ?? ''}',
                    _formatearCantidad(_num(fila['cantidad'])),
                    money(_num(fila['ganancia'])),
                    '${_num(fila['margen_porcentaje']).toStringAsFixed(2)}%',
                  ],
              ],
              headerStyle: pw.TextStyle(
                fontSize: 9,
                fontWeight: pw.FontWeight.bold,
              ),
              cellStyle: const pw.TextStyle(fontSize: 9),
              headerDecoration: const pw.BoxDecoration(
                color: PdfColors.grey200,
              ),
              cellAlignments: {
                0: pw.Alignment.centerLeft,
                1: pw.Alignment.centerRight,
                2: pw.Alignment.centerRight,
                3: pw.Alignment.centerRight,
              },
            ),
        ],
        section(detalleTitulo),
        if (detalleFilas.isEmpty)
          pw.Text(
            'Sin movimientos en el periodo.',
            style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey700),
          )
        else
          pw.TableHelper.fromTextArray(
            headers: detalleHeaders,
            data: detalleFilas,
            headerStyle: pw.TextStyle(
              fontSize: 9,
              fontWeight: pw.FontWeight.bold,
            ),
            cellStyle: const pw.TextStyle(fontSize: 9),
            headerDecoration: const pw.BoxDecoration(color: PdfColors.grey200),
            cellAlignments: {
              for (int i = 0; i < detalleHeaders.length; i++)
                i: i == 0 ? pw.Alignment.centerLeft : pw.Alignment.centerRight,
            },
          ),
        section('Top productos'),
        if (productoRows.isEmpty)
          pw.Text(
            'Sin datos.',
            style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey700),
          )
        else
          pw.TableHelper.fromTextArray(
            headers: const ['Producto', 'Detalle', 'Total'],
            data: productoRows,
            headerStyle: pw.TextStyle(
              fontSize: 9,
              fontWeight: pw.FontWeight.bold,
            ),
            cellStyle: const pw.TextStyle(fontSize: 9),
            headerDecoration: const pw.BoxDecoration(color: PdfColors.grey200),
            cellAlignments: {
              0: pw.Alignment.centerLeft,
              1: pw.Alignment.centerLeft,
              2: pw.Alignment.centerRight,
            },
          ),
        section('Top clientes'),
        if (clienteRows.isEmpty)
          pw.Text(
            'Sin datos.',
            style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey700),
          )
        else
          pw.TableHelper.fromTextArray(
            headers: const ['Cliente', 'Ventas', 'Total'],
            data: clienteRows,
            headerStyle: pw.TextStyle(
              fontSize: 9,
              fontWeight: pw.FontWeight.bold,
            ),
            cellStyle: const pw.TextStyle(fontSize: 9),
            headerDecoration: const pw.BoxDecoration(color: PdfColors.grey200),
            cellAlignments: {
              0: pw.Alignment.centerLeft,
              1: pw.Alignment.centerLeft,
              2: pw.Alignment.centerRight,
            },
          ),
        pw.SizedBox(height: 18),
        pw.Divider(),
        pw.Text(
          'Cafe Valdivia - Reporte generado automáticamente',
          style: const pw.TextStyle(fontSize: 8, color: PdfColors.grey700),
        ),
      ],
    ),
  );

  return doc.save();
}

double _num(dynamic v) {
  if (v is num) return v.toDouble();
  return double.tryParse(v?.toString() ?? '') ?? 0;
}

String _formatearCantidad(double v) {
  if (v == v.roundToDouble()) return v.toInt().toString();
  return v.toStringAsFixed(2);
}
