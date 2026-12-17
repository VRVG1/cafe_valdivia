import 'dart:typed_data';

import 'package:cafe_valdivia/core/utils/format_currency.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

class ReciboCompraItem {
  const ReciboCompraItem({
    required this.producto,
    required this.cantidad,
    required this.precio,
    required this.total,
  });

  final String producto;
  final double cantidad;
  final double precio;
  final double total;
}

/// Genera un comprobante de compra en PDF (A4 imprimible).
Future<Uint8List> generarReciboCompraPdf({
  required int idCompra,
  required DateTime fecha,
  required String proveedor,
  required String estado,
  required List<ReciboCompraItem> items,
  required double total,
  String? notas,
}) async {
  final doc = pw.Document();
  final generado = DateFormat("dd/MM/yyyy HH:mm").format(DateTime.now());
  final fechaFmt = DateFormat("dd/MM/yyyy HH:mm", 'es').format(fecha);

  String money(num v) => moneda(v);
  String cant(double v) {
    if (v == v.roundToDouble()) return v.toInt().toString();
    return v.toStringAsFixed(2);
  }

  pw.Widget kv(String k, String v, {bool bold = false, PdfColor? color}) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 2),
      child: pw.Row(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Expanded(flex: 3, child: pw.Text(k, style: const pw.TextStyle(fontSize: 10))),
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
        child: pw.Text(title, style: pw.TextStyle(fontSize: 12, fontWeight: pw.FontWeight.bold)),
      );

  final itemRows = [
    for (final it in items)
      [it.producto, cant(it.cantidad), money(it.precio), money(it.total)],
  ];

  doc.addPage(
    pw.MultiPage(
      pageFormat: PdfPageFormat.a4,
      margin: const pw.EdgeInsets.all(28),
      build: (context) => [
        pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.start, children: [
              pw.Text('Cafe Valdivia', style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold)),
              pw.SizedBox(height: 2),
              pw.Text('Comprobante de compra', style: const pw.TextStyle(fontSize: 12)),
            ]),
            pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.end, children: [
              pw.Text('Compra #$idCompra', style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold)),
              pw.Text(fechaFmt, style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey700)),
              pw.Text('Generado: $generado', style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey700)),
            ]),
          ],
        ),
        pw.SizedBox(height: 8),
        pw.Divider(),
        section('Proveedor'),
        kv('Nombre', proveedor.isEmpty ? 'Sin proveedor' : proveedor),
        kv('Estado', estado),
        section('Detalle'),
        if (itemRows.isEmpty)
          pw.Text('Sin productos.', style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey700))
        else
          pw.TableHelper.fromTextArray(
            headers: const ['Producto', 'Cant.', 'Precio', 'Total'],
            data: itemRows,
            headerStyle: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold),
            cellStyle: const pw.TextStyle(fontSize: 9),
            headerDecoration: const pw.BoxDecoration(color: PdfColors.grey200),
            cellAlignments: {
              0: pw.Alignment.centerLeft,
              1: pw.Alignment.centerRight,
              2: pw.Alignment.centerRight,
              3: pw.Alignment.centerRight,
            },
          ),
        pw.SizedBox(height: 8),
        pw.Divider(),
        kv('Total', money(total), bold: true),
        if ((notas ?? '').trim().isNotEmpty) ...[
          section('Notas'),
          pw.Text(notas!.trim(), style: const pw.TextStyle(fontSize: 10)),
        ],
        pw.SizedBox(height: 24),
        pw.Divider(),
        pw.Center(
          child: pw.Text(
            'Comprobante interno - Cafe Valdivia',
            style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey700),
          ),
        ),
      ],
    ),
  );

  return doc.save();
}
