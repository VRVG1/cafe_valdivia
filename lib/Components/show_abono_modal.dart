import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// Datos capturados en el modal de abono.
class AbonoForm {
  const AbonoForm({required this.monto, required this.fecha, this.nota});

  final double monto;
  final DateTime fecha;
  final String? nota;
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
}) async {
  final montoController = TextEditingController(text: saldo.toStringAsFixed(2));
  final notaController = TextEditingController(text: notaInicial ?? '');
  DateTime fechaSeleccionada = fechaInicial ?? DateTime.now();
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
