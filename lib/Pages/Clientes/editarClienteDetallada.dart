import 'package:cafe_valdivia/Components/entity_header.dart';
import 'package:cafe_valdivia/Components/pop_scope_guard.dart';
import 'package:cafe_valdivia/Components/snack_bar_message.dart';
import 'package:cafe_valdivia/core/models/cliente.dart';
import 'package:cafe_valdivia/core/models/cliente_extension.dart';
import 'package:cafe_valdivia/core/theme/app_constants.dart';
import 'package:cafe_valdivia/core/utils/db_error_handler.dart';
import 'package:cafe_valdivia/providers/Cliente/cliente_provider.dart';
import 'package:cafe_valdivia/core/layout/app_layout.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class EditarClienteDetallado extends ConsumerStatefulWidget {
  final Cliente cliente;
  const EditarClienteDetallado({super.key, required this.cliente});

  @override
  EditarClienteDetalladoState createState() => EditarClienteDetalladoState();
}

class EditarClienteDetalladoState
    extends ConsumerState<EditarClienteDetallado> {
  late final TextEditingController _nombreController = TextEditingController(
    text: widget.cliente.nombre,
  );
  late final TextEditingController _apellidoController = TextEditingController(
    text: widget.cliente.apellido,
  );
  late final TextEditingController _telefonoController = TextEditingController(
    text: widget.cliente.telefono,
  );
  late final TextEditingController _emailController = TextEditingController(
    text: widget.cliente.email,
  );
  late final TextEditingController _kilosController = TextEditingController(
    //text: "100",
    text: widget.cliente.id.toString(),
  );
  late final TextEditingController _ventasController = TextEditingController(
    text: "2800",
  );
  late final String acronimo = widget.cliente.iniciales;
  late final int? _id = widget.cliente.id;

  final _formKey = GlobalKey<FormState>();

  late String _initialNombre;
  late String _initialApellido;
  late String _initialTelefono;
  late String _initialEmail;
  late bool _esDistribuidor;
  late bool _initialEsDistribuidor;

  @override
  void initState() {
    super.initState();
    _initialNombre = widget.cliente.nombre;
    _initialApellido = widget.cliente.apellido;
    _initialTelefono = widget.cliente.telefono.toString();
    _initialEmail = widget.cliente.email ?? '';
    _esDistribuidor = widget.cliente.esDistribuidor;
    _initialEsDistribuidor = widget.cliente.esDistribuidor;
  }

  bool get _isDirty {
    return _nombreController.text != _initialNombre ||
        _apellidoController.text != _initialApellido ||
        _telefonoController.text != _initialTelefono ||
        _emailController.text != _initialEmail ||
        _esDistribuidor != _initialEsDistribuidor;
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _apellidoController.dispose();
    _telefonoController.dispose();
    _emailController.dispose();
    _kilosController.dispose();
    _ventasController.dispose();
    super.dispose();
  }

  void dialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Confirmar Modificación'),
          content: const Text(
            '¿Estás seguro de que deseas modificar los datos de este cliente?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
              },
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: () {
                _saveChanges(dialogContext);
              },
              child: const Text('Modificar'),
            ),
          ],
        );
      },
    );
  }

  void _saveChanges(BuildContext dialogContext) async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      Navigator.of(dialogContext).pop(); // Close dialog
      return;
    }

    if (_id == null) {
      Navigator.of(dialogContext).pop(); // Close dialog
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Error: No se puede actualizar un cliente sin ID.'),
          ),
        );
      }
      return;
    }

    final nombre = _nombreController.text;
    final apellido = _apellidoController.text;
    final telefono = _telefonoController.text;
    final email = _emailController.text;

    final Cliente clienteModificado = Cliente(
      id: _id,
      nombre: nombre,
      apellido: apellido,
      telefono: telefono,
      email: email,
      esDistribuidor: _esDistribuidor,
    );

    try {
      await ref.read(clienteProvider.notifier).updateElement(clienteModificado);
    } catch (e) {
      if (!context.mounted) return;
      showCustomSnackBar(
        context: context,
        mensaje: traducirErrorBD(e),
        isError: true,
      );
      return;
    }

    if (mounted) {
      Navigator.of(dialogContext).pop(); // Close dialog
      Navigator.of(context).pop(); // Close edit screen
    }
  }

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return PopScopeGuard(
      isDirty: _isDirty,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            "Editar Cliente",
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          centerTitle: false,
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 24.0),
              child: FilledButton(
                onPressed: () {
                  dialog(context);
                },
                child: Text(
                  "Guardar",
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.onPrimary,
                  ),
                ),
              ),
            ),
          ],
        ),
        body: SingleChildScrollView(
          padding: AppLayout.centeredPadding(context, vertical: 16),
          child: Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                EntityHeader(
                  initials: acronimo,
                  name: "${widget.cliente.nombre} ${widget.cliente.apellido}",
                  compact: true,
                ),
                const SizedBox(height: 32),
                Text(
                  "Información Personal",
                  style: theme.textTheme.titleMedium,
                ),
                const SizedBox(height: 24),
                _buildTextField(label: "Nombre", controller: _nombreController),
                const SizedBox(height: 24),
                _buildTextField(
                  label: "Apellido",
                  controller: _apellidoController,
                ),
                const SizedBox(height: 24),
                Text("Datos de Contanto", style: theme.textTheme.titleMedium),
                const SizedBox(height: 24),
                _buildTextField(
                  label: "Telefono",
                  icon: Icons.phone_android_rounded,
                  controller: _telefonoController,
                ),
                const SizedBox(height: 24),
                _buildTextField(
                  label: "Email",
                  icon: Icons.email_rounded,
                  controller: _emailController,
                ),
                const SizedBox(height: 24),
                SwitchListTile(
                  title: const Text("Cliente distribuidor"),
                  subtitle: const Text(
                    "Aplica el precio especial de distribuidor al vender",
                  ),
                  value: _esDistribuidor,
                  onChanged: (value) => setState(() => _esDistribuidor = value),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    Key? key,
    String? label,
    IconData? icon,
    String suffixText = '',
    TextEditingController? controller,
    String? Function(String?)? validator,
  }) {
    final theme = Theme.of(context);
    return TextFormField(
      key: key,
      controller: controller,
      validator: validator,
      onChanged: (value) {
        setState(() {});
      },
      style: theme.textTheme.bodyLarge?.copyWith(
        fontWeight: FontWeight.w500,
        color: theme.colorScheme.onSurface,
      ),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: theme.textTheme.bodyMedium?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
        prefixIcon: icon != null
            ? Padding(
                padding: const EdgeInsetsGeometry.symmetric(horizontal: 10.0),
                child: Icon(icon, color: theme.colorScheme.primary),
              )
            : null,
        suffixText: suffixText,
        suffixStyle: theme.textTheme.bodySmall?.copyWith(
          fontWeight: FontWeight.w600,
          color: theme.colorScheme.primary,
        ),
        border: OutlineInputBorder(borderRadius: AppRadius.xlCircular),
        enabledBorder: OutlineInputBorder(),
        errorBorder: OutlineInputBorder(
          // Borde en caso de error
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.error,
            width: 2.0,
          ),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.error,
            width: 2.0,
          ),
        ),
        contentPadding: const EdgeInsetsGeometry.symmetric(
          horizontal: 20.0,
          vertical: 16.0,
        ),
      ),
    );
  }
}
