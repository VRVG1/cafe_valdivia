import 'dart:typed_data';

import 'package:cafe_valdivia/core/models/caja.dart';
import 'package:cafe_valdivia/core/models/cuenta_digital.dart';
import 'package:cafe_valdivia/core/utils/format_currency.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

/// Genera un reporte PDF imprimible del cierre de caja.
Future<Uint8List> generarCierreCajaPdf({
  required DateTime fecha,
  required ResumenVentasDia resumen,
  required BaseValidacionCaja base,
  required double fondoInicial,
  required double totalIngresos,
  required double totalRetiros,
  required double totalGastos,
  required double esperado,
  required double totalEfectivo,
  required double totalDigital,
  required double totalContado,
  required double diferencia,
  required bool bloqueada,
  required String? motivoDiferencia,
  required String? notas,
  required Map<int, int> cantidades,
  required List<CuentaDigital> cuentas,
  required double Function(int idCuenta) montoCuenta,
  required List<CajaMovimiento> movimientos,
}) async {
  final doc = pw.Document();
  final formatoFecha = DateFormat("EEEE d 'de' MMMM 'de' yyyy", 'es');
  final fechaTexto = formatoFecha.format(DateTime(fecha.year, fecha.month, fecha.day));
  final generado = DateFormat("dd/MM/yyyy HH:mm").format(DateTime.now());

  String money(num value) => moneda(value);
  final baseMonto = base == BaseValidacionCaja.ventas ? resumen.totalVentas : resumen.totalAbonos;
  final estado = bloqueada ? 'Bloqueado' : 'Sin bloquear';
  final estadoDif = diferencia.abs() < 0.005
      ? 'Cuadrada'
      : (diferencia > 0 ? 'Sobra ${money(diferencia)}' : 'Falta ${money(diferencia.abs())}');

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

  final denomRows = <List<String>>[
    for (final d in denominacionesCaja)
      if ((cantidades[d] ?? 0) > 0)
        [money(d), '${cantidades[d] ?? 0}', money(d * (cantidades[d] ?? 0))],
  ];

  final cuentaRows = <List<String>>[
    for (final c in cuentas)
      if (c.id != null && montoCuenta(c.id!).abs() > 0.004)
        [c.nombre, c.tipo.etiqueta, money(montoCuenta(c.id!))],
  ];

  final movRows = <List<String>>[
    for (final m in movimientos)
      [m.tipo.etiqueta, money(m.monto), (m.nota ?? '').trim()],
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
              pw.Text('Reporte de cierre de caja', style: const pw.TextStyle(fontSize: 12)),
            ]),
            pw.Column(crossAxisAlignment: pw.CrossAxisAlignment.end, children: [
              pw.Text(fechaTexto, style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold)),
              pw.Text('Generado: $generado', style: const pw.TextStyle(fontSize: 9, color: PdfColors.grey700)),
            ]),
          ],
        ),
        pw.SizedBox(height: 8),
        pw.Divider(),
        pw.Row(children: [
          pw.Expanded(child: pw.Text('Estado: $estado', style: const pw.TextStyle(fontSize: 10))),
          pw.Expanded(child: pw.Text('Base: ${base.etiqueta}', style: const pw.TextStyle(fontSize: 10), textAlign: pw.TextAlign.right)),
        ]),
        section('Resumen'),
        kv('Ventas del día (${resumen.numVentas})', money(resumen.totalVentas)),
        kv('Cobros del día (total)', money(resumen.totalAbonos)),
        kv('Cobros en efectivo', money(resumen.totalAbonosEfectivo)),
        kv('Cobros en digital', money(resumen.totalAbonosDigital)),
        kv('Fondo de caja', money(fondoInicial)),
        kv('Ingresos de efectivo', money(totalIngresos)),
        kv('Retiros', '- ${money(totalRetiros)}'),
        kv('Gastos', '- ${money(totalGastos)}'),
        pw.Divider(),
        kv('Base seleccionada (${base.etiqueta})', money(baseMonto), bold: true),
        kv('Esperado en caja', money(esperado), bold: true),
        kv('Efectivo contado', money(totalEfectivo)),
        kv('Cuentas digitales', money(totalDigital)),
        kv('Total en caja', money(totalContado), bold: true),
        kv(
          'Diferencia',
          '${diferencia >= 0 ? '+' : '-'} ${money(diferencia.abs())} ($estadoDif)',
          bold: true,
          color: diferencia.abs() < 0.005 ? PdfColors.green800 : (diferencia > 0 ? PdfColors.green800 : PdfColors.red800),
        ),
        if ((motivoDiferencia ?? '').trim().isNotEmpty) ...[
          section('Motivo de diferencia'),
          pw.Text(motivoDiferencia!.trim(), style: const pw.TextStyle(fontSize: 10)),
        ],
        section('Efectivo por denominación'),
        if (denomRows.isEmpty)
          pw.Text('Sin efectivo contado.', style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey700))
        else
          pw.TableHelper.fromTextArray(
            headers: const ['Denominación', 'Cantidad', 'Subtotal'],
            data: denomRows,
            headerStyle: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold),
            cellStyle: const pw.TextStyle(fontSize: 9),
            headerDecoration: const pw.BoxDecoration(color: PdfColors.grey200),
            cellAlignments: {0: pw.Alignment.centerLeft, 1: pw.Alignment.centerRight, 2: pw.Alignment.centerRight},
          ),
        pw.Align(
          alignment: pw.Alignment.centerRight,
          child: pw.Padding(
            padding: const pw.EdgeInsets.only(top: 4),
            child: pw.Text('Total efectivo: ${money(totalEfectivo)}', style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold)),
          ),
        ),
        section('Cuentas digitales'),
        if (cuentaRows.isEmpty)
          pw.Text('Sin saldos digitales registrados.', style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey700))
        else
          pw.TableHelper.fromTextArray(
            headers: const ['Cuenta', 'Tipo', 'Saldo'],
            data: cuentaRows,
            headerStyle: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold),
            cellStyle: const pw.TextStyle(fontSize: 9),
            headerDecoration: const pw.BoxDecoration(color: PdfColors.grey200),
            cellAlignments: {0: pw.Alignment.centerLeft, 1: pw.Alignment.centerLeft, 2: pw.Alignment.centerRight},
          ),
        pw.Align(
          alignment: pw.Alignment.centerRight,
          child: pw.Padding(
            padding: const pw.EdgeInsets.only(top: 4),
            child: pw.Text('Total digital: ${money(totalDigital)}', style: pw.TextStyle(fontSize: 10, fontWeight: pw.FontWeight.bold)),
          ),
        ),
        section('Movimientos de efectivo'),
        if (movRows.isEmpty)
          pw.Text('Sin movimientos.', style: const pw.TextStyle(fontSize: 10, color: PdfColors.grey700))
        else
          pw.TableHelper.fromTextArray(
            headers: const ['Tipo', 'Monto', 'Nota'],
            data: movRows,
            headerStyle: pw.TextStyle(fontSize: 9, fontWeight: pw.FontWeight.bold),
            cellStyle: const pw.TextStyle(fontSize: 9),
            headerDecoration: const pw.BoxDecoration(color: PdfColors.grey200),
            cellAlignments: {0: pw.Alignment.centerLeft, 1: pw.Alignment.centerRight, 2: pw.Alignment.centerLeft},
          ),
        if ((notas ?? '').trim().isNotEmpty) ...[
          section('Notas'),
          pw.Text(notas!.trim(), style: const pw.TextStyle(fontSize: 10)),
        ],
        pw.SizedBox(height: 24),
        pw.Divider(),
        pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Column(children: [
              pw.Container(width: 180, height: 0.5, color: PdfColors.grey700),
              pw.SizedBox(height: 4),
              pw.Text('Responsable', style: const pw.TextStyle(fontSize: 9)),
            ]),
            pw.Column(children: [
              pw.Container(width: 180, height: 0.5, color: PdfColors.grey700),
              pw.SizedBox(height: 4),
              pw.Text('Revisión', style: const pw.TextStyle(fontSize: 9)),
            ]),
          ],
        ),
      ],
    ),
  );

  return doc.save();
}
