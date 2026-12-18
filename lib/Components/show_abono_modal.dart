import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// Datos capturados en el modal de abono.
class AbonoForm {
  const AbonoForm({
    required this.monto,
    required this.fecha,
    this.nota,
    this.metodoPago = 'efectivo',
    this.idCuenta,
  });

  final double monto;
  final DateTime fecha;
  final String? nota;
  final String metodoPago;
  final int? idCuenta;
}

/// Modal reutilizable para registrar abonos de una venta.
///
/// [saldo] es lo que falta por liquidar. Con [permitirCero] en `true`, un
/// monto de 0 significa "dejar la venta pendiente", útil al confirmar una venta
/// nueva donde el usuario elige cuánto abona en ese momento.
Future<AbonoForm?> showAbonoModal({
  required BuildContext context,
  required String titulo,
  required String cuerpo,
  required double saldo,
  bool permitirCero = false,
  DateTime? fechaInicial,
  String? notaInicial,
  String textoBoton = 'Registrar',
  List<Map<String, dynamic>> cuentasDigitales = const [],
}) async {
  final montoController = TextEditingController(text: saldo.toStringAsFixed(2));
  final notaController = TextEditingController(text: notaInicial ?? '');
  DateTime fechaSeleccionada = fechaInicial ?? DateTime.now();
  String metodoPago = 'efectivo';
  int? idCuenta = cuentasDigitales.isNotEmpty
      ? cuentasDigitales.first['id'] as int?
      : null;
  String? errorMonto;

  final resultado = await showDialog<AbonoForm>(
    context: context,
    builder: (dialogContext) {
      return StatefulBuilder(
        builder: (context, setState) {
          Future<void> seleccionarFecha() async {
            final DateTime? fecha = await showDatePicker(
              context: context,
              initialDate: fechaSeleccionada,
              firstDate: DateTime(2000),
              lastDate: DateTime(2100),
            );
            if (fecha == null || !context.mounted) return;
            final TimeOfDay? hora = await showTimePicker(
              context: context,
              initialTime: TimeOfDay.fromDateTime(fechaSeleccionada),
            );
            if (hora == null || !context.mounted) return;
            setState(() {
              fechaSeleccionada = DateTime(
                fecha.year,
                fecha.month,
                fecha.day,
                hora.hour,
                hora.minute,
              );
            });
          }

          void confirmar() {
            final monto = double.tryParse(
              montoController.text.replaceAll(',', '.'),
            );
            if (monto == null || (permitirCero ? monto < 0 : monto <= 0)) {
              setState(() => errorMonto = 'Ingresá un monto válido');
              return;
            }
            if (monto > saldo + 0.01) {
              setState(
                () => errorMonto =
                    'No puede superar el saldo de \$${saldo.toStringAsFixed(2)}',
              );
              return;
            }
            final nota = notaController.text.trim();
            Navigator.of(context).pop(
              AbonoForm(
                monto: monto,
                fecha: fechaSeleccionada,
                nota: nota.isEmpty ? null : nota,
                metodoPago: metodoPago,
                idCuenta: metodoPago == 'digital' ? idCuenta : null,
              ),
            );
          }

          return AlertDialog(
            title: Text(titulo),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(cuerpo),
                  const SizedBox(height: 16),
                  TextField(
                    controller: montoController,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    decoration: InputDecoration(
                      labelText: permitirCero
                          ? 'Abono inicial (0 = dejar pendiente)'
                          : 'Monto del abono',
                      prefixText: r'$ ',
                      errorText: errorMonto,
                      border: const OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    initialValue: metodoPago,
                    decoration: const InputDecoration(
                      labelText: 'Método de pago',
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(value: 'efectivo', child: Text('Efectivo')),
                      DropdownMenuItem(value: 'digital', child: Text('Cuenta digital')),
                    ],
                    onChanged: (v) => setState(() => metodoPago = v ?? 'efectivo'),
                  ),
                  if (metodoPago == 'digital') ...[
                    const SizedBox(height: 12),
                    if (cuentasDigitales.isEmpty)
                      const Text('No hay cuentas digitales activas. Se guardará como digital sin cuenta.')
                    else
                      DropdownButtonFormField<int>(
                        initialValue: idCuenta,
                        decoration: const InputDecoration(
                          labelText: 'Cuenta digital',
                          border: OutlineInputBorder(),
                        ),
                        items: [
                          for (final c in cuentasDigitales)
                            DropdownMenuItem(
                              value: c['id'] as int,
                              child: Text(c['nombre']?.toString() ?? 'Cuenta'),
                            ),
                        ],
                        onChanged: (v) => setState(() => idCuenta = v),
                      ),
                  ],
                  const SizedBox(height: 12),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.calendar_month_outlined),
                    title: const Text('Fecha del abono'),
                    subtitle: Text(
                      DateFormat(
                        'dd/MM/yyyy HH:mm',
                        'es',
                      ).format(fechaSeleccionada),
                    ),
                    onTap: seleccionarFecha,
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: notaController,
                    decoration: const InputDecoration(
                      labelText: 'Nota (opcional)',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Cancelar'),
              ),
              FilledButton(onPressed: confirmar, child: Text(textoBoton)),
            ],
          );
        },
      );
    },
  );

  montoController.dispose();
  notaController.dispose();
  return resultado;
}
