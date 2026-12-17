import 'dart:typed_data';

import 'package:cafe_valdivia/core/utils/format_currency.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

class ReciboVentaItem {
  const ReciboVentaItem({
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

class ReciboAbonoItem {
  const ReciboAbonoItem({
    required this.fecha,
    required this.monto,
    this.nota,
    this.metodoPago,
  });

  final DateTime fecha;
  final double monto;
  final String? nota;
  final String? metodoPago;
}

/// Genera un recibo/ticket de venta en PDF (formato A4 imprimible).
Future<Uint8List> generarReciboVentaPdf({
  required int idVenta,
  required DateTime fecha,
  required String cliente,
  required String estado,
  required List<ReciboVentaItem> items,
  required double total,
  required double abonado,
  required double saldo,
  String? notas,
  List<ReciboAbonoItem> abonos = const [],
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

  final abonoRows = [
    for (final a in abonos)
      [
        DateFormat('dd/MM/yyyy HH:mm').format(a.fecha),
        a.metodoPago == null || a.metodoPago!.isEmpty
            ? '-'
            : (a.metodoPago == 'digital' ? 'Digital' : 'Efectivo'),
        money(a.monto),
        (a.nota ?? '').trim(),
      ],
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
              pw.Text('Recibo de venta', style: const pw.TextStyle(fontSize: 12)),
            ]),
            pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.end, children: [
              pw.Text('Venta #$idVenta', style: pw.TextStyle(fontSize: 11, fontWeight: pw.FontWeight.bold)),
              pw.Text(fechaFmt, style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey700)),
              pw.Text('Generado: $generado', style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey700)),
            ]),
          ],
        ),
        pw.SizedBox(height: 8),
        pw.Divider(),
        section('Cliente'),
        kv('Nombre', cliente.isEmpty ? 'Sin cliente' : cliente),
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
        kv('Abonado', money(abonado)),
        kv(
          'Saldo pendiente',
          money(saldo),
          bold: true,
          color: saldo > 0 ? PdfColors.red800 : PdfColors.green800,
        ),
        if (abonos.isNotEmpty) ...[
          section('Abonos'),
          pw.TableHelper.fromTextArray(
            headers: const ['Fecha', 'Método', 'Monto', 'Nota'],
            data: abonoRows,
            headerStyle: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold),
            cellStyle: const pw.TextStyle(fontSize: 9),
            headerDecoration: const pw.BoxDecoration(color: PdfColors.grey200),
            cellAlignments: {
              0: pw.Alignment.centerLeft,
              1: pw.Alignment.centerLeft,
              2: pw.Alignment.centerRight,
              3: pw.Alignment.centerLeft,
            },
          ),
        ],
        if ((notas ?? '').trim().isNotEmpty) ...[
          section('Notas'),
          pw.Text(notas!.trim(), style: const pw.TextStyle(fontSize: 10)),
        ],
        pw.SizedBox(height: 24),
        pw.Divider(),
        pw.Center(
          child: pw.Text(
            'Gracias por su compra',
            style: pw.TextStyle(fontSize: 10, fontStyle: pw.FontStyle.italic),
          ),
        ),
      ],
    ),
  );

  return doc.save();
}
