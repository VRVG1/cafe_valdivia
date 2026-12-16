import 'dart:convert';

import 'package:cafe_valdivia/Components/app_navigation.dart';
import 'package:cafe_valdivia/Components/error_view.dart';
import 'package:cafe_valdivia/Components/snack_bar_message.dart';
import 'package:cafe_valdivia/Pages/Caja/historial_caja_page.dart';
import 'package:cafe_valdivia/core/models/caja.dart';
import 'package:cafe_valdivia/core/models/cuenta_digital.dart';
import 'package:cafe_valdivia/core/theme/app_constants.dart';
import 'package:cafe_valdivia/core/utils/format_currency.dart';
import 'package:cafe_valdivia/providers/Caja/caja_providers.dart';
import 'package:file_picker/file_picker.dart';
import 'package:cafe_valdivia/Pages/Caja/caja_reporte_pdf.dart';
import 'package:cafe_valdivia/core/layout/app_layout.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_3_expressive/material_3_expressive.dart';
import 'package:printing/printing.dart';

/// Cierre de caja de un día.
///
/// Permite contar billetes y monedas, registrar el saldo de las cuentas
/// digitales y comparar el total contado contra las ventas del día.
class CajaPage extends ConsumerStatefulWidget {
  const CajaPage({super.key, this.fechaInicial});

  /// Fecha que se abre al entrar. Por defecto se usa el día actual.
  final DateTime? fechaInicial;

  @override
  ConsumerState<CajaPage> createState() => _CajaPageState();
}

class _CajaPageState extends ConsumerState<CajaPage> {
  late DateTime _fecha;

  bool _cargando = true;
  String? _error;
  bool _guardando = false;

  ResumenVentasDia _resumen = const ResumenVentasDia();
  List<CuentaDigital> _cuentas = const [];

  /// Valor esperado que se guardó en el último cierre cargado. Sirve para
  /// avisar si las ventas o los cobros cambiaron después de guardar.
  double? _esperadoGuardado;

  /// Base con la que se valida el conteo.
  BaseValidacionCaja _base = BaseValidacionCaja.ventas;

  /// Un cierre guardado se bloquea para evitar ediciones accidentales.
  bool _bloqueada = false;

  final List<CajaMovimiento> _movimientos = [];

  final Map<int, TextEditingController> _cantidadCtrl = {};
  final Map<int, TextEditingController> _montoCtrl = {};
  final TextEditingController _fondoCtrl = TextEditingController();
  final TextEditingController _notasCtrl = TextEditingController();
  final TextEditingController _motivoDiferenciaCtrl = TextEditingController();

  bool get _soloLectura => _bloqueada;

  @override
  void initState() {
    super.initState();
    _fecha = soloFecha(widget.fechaInicial ?? DateTime.now());
    for (final denominacion in denominacionesCaja) {
      _cantidadCtrl[denominacion] = TextEditingController();
    }
    _cargar();
  }

  @override
  void dispose() {
    for (final controller in _cantidadCtrl.values) {
      controller.dispose();
    }
    for (final controller in _montoCtrl.values) {
      controller.dispose();
    }
    _fondoCtrl.dispose();
    _notasCtrl.dispose();
    _motivoDiferenciaCtrl.dispose();
    super.dispose();
  }

  // ---------------------------------------------------------------------------
  // Carga y guardado
  // ---------------------------------------------------------------------------

  Future<void> _cargar() async {
    setState(() {
      _cargando = true;
      _error = null;
    });

    try {
      final cajaRepo = ref.read(cajaRepositoryProvider);
      final cuentaRepo = ref.read(cuentaDigitalRepositoryProvider);

      final resumen = await cajaRepo.resumenVentasDia(_fecha);
      final completa = await cajaRepo.obtenerCaja(_fecha);
      final cuentas = await cuentaRepo.obtenerActivas();

      if (!mounted) return;

      for (final denominacion in denominacionesCaja) {
        final cantidad = completa.cantidades[denominacion] ?? 0;
        _cantidadCtrl[denominacion]?.text = cantidad == 0 ? '' : '$cantidad';
      }

      // Quita controladores de cuentas que ya no están activas.
      final idsActivos = cuentas
          .map((cuenta) => cuenta.id)
          .whereType<int>()
          .toSet();
      for (final id in _montoCtrl.keys.toList()) {
        if (!idsActivos.contains(id)) {
          _montoCtrl.remove(id)?.dispose();
        }
      }

      for (final cuenta in cuentas) {
        final id = cuenta.id;
        if (id == null) continue;
        final saldo = completa.saldosCuenta[id] ?? 0;
        final controller = _montoCtrl[id] ?? TextEditingController();
        controller.text = _textoMonto(saldo);
        _montoCtrl[id] = controller;
      }

      _notasCtrl.text = completa.caja?.notas ?? '';
      _motivoDiferenciaCtrl.text = completa.caja?.motivoDiferencia ?? '';
      _fondoCtrl.text = _textoMonto(completa.caja?.fondoInicial ?? 0);
      _movimientos
        ..clear()
        ..addAll(completa.movimientos);

      final base = completa.caja?.baseValidacion ?? _base;
      final baseMonto = base == BaseValidacionCaja.ventas
          ? completa.caja?.totalVentas ?? resumen.totalVentas
          : completa.caja?.totalAbonos ?? resumen.totalAbonos;
      final esperadoGuardado = completa.caja == null
          ? null
          : baseMonto + completa.caja!.fondoInicial + completa.totalMovimientos;

      setState(() {
        _resumen = resumen;
        _cuentas = cuentas;
        _base = base;
        _esperadoGuardado = esperadoGuardado;
        _bloqueada = completa.caja?.bloqueada ?? false;
        _cargando = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _error = error.toString();
        _cargando = false;
      });
    }
  }

  Future<void> _guardar() async {
    if (_bloqueada) return;
    setState(() => _guardando = true);
    try {
      final repo = ref.read(cajaRepositoryProvider);

      // Se vuelven a leer las ventas para guardar el valor más reciente.
      final resumen = await repo.resumenVentasDia(_fecha);
      final cantidades = <int, int>{
        for (final denominacion in denominacionesCaja)
          denominacion: _cantidad(denominacion),
      };
      final saldos = <int, double>{
        for (final cuenta in _cuentas)
          if (cuenta.id != null) cuenta.id!: _monto(cuenta.id!),
      };
      final fondoInicial = _parseMonto(_fondoCtrl.text);

      final diferencia = _totalContado - _esperado;
      final motivo = _motivoDiferenciaCtrl.text.trim();
      if (diferencia.abs() >= 0.005 && motivo.isEmpty) {
        throw Exception(
          'La caja tiene diferencia. Escribe un motivo antes de guardar.',
        );
      }

      await repo.guardarCaja(
        fecha: _fecha,
        resumen: resumen,
        cantidades: cantidades,
        saldosCuenta: saldos,
        fondoInicial: fondoInicial,
        movimientos: List.of(_movimientos),
        baseValidacion: _base,
        notas: _notasCtrl.text,
        motivoDiferencia: motivo,
      );

      ref.invalidate(historialCajaProvider);

      if (!mounted) return;
      final baseMonto = _base == BaseValidacionCaja.ventas
          ? resumen.totalVentas
          : resumen.totalAbonos;
      setState(() {
        _resumen = resumen;
        _esperadoGuardado = baseMonto + fondoInicial + _totalMovimientos;
        _bloqueada = true;
        _guardando = false;
      });
      showCustomSnackBar(
        context: context,
        mensaje: 'Cierre de caja guardado y bloqueado',
      );
    } catch (error) {
      if (!mounted) return;
      setState(() => _guardando = false);
      showCustomSnackBar(
        context: context,
        mensaje: 'No se pudo guardar la caja: $error',
        isError: true,
      );
    }
  }

  /// Desbloquea el cierre guardado para poder corregirlo.
  Future<void> _desbloquear() async {
    final confirmado = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Editar cierre bloqueado'),
        content: const Text(
          'Este cierre ya está guardado. Si lo desbloqueas podrás modificar '
          'el conteo, el fondo, los movimientos y las cuentas.\n\n'
          'Al volver a guardar, el cierre se bloqueará otra vez.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Desbloquear'),
          ),
        ],
      ),
    );
    if (confirmado != true || !mounted) return;

    try {
      final desbloqueada = await ref
          .read(cajaRepositoryProvider)
          .desbloquearCaja(_fecha);
      if (!mounted) return;
      if (!desbloqueada) {
        showCustomSnackBar(
          context: context,
          mensaje: 'No se encontró el cierre para desbloquear',
          isError: true,
        );
        return;
      }
      setState(() => _bloqueada = false);
      showCustomSnackBar(
        context: context,
        mensaje: 'Cierre desbloqueado. Recuerda volver a guardarlo.',
      );
    } catch (error) {
      if (!mounted) return;
      showCustomSnackBar(
        context: context,
        mensaje: 'No se pudo desbloquear el cierre: $error',
        isError: true,
      );
    }
  }

  // ---------------------------------------------------------------------------
  // Cuentas digitales
  // ---------------------------------------------------------------------------

  Future<void> _agregarCuenta() async {
    final datos = await showDialog<_DatosCuenta>(
      context: context,
      builder: (_) => const _CuentaDigitalDialog(),
    );
    if (datos == null || !mounted) return;

    try {
      final repo = ref.read(cuentaDigitalRepositoryProvider);
      final id = await repo.create(
        CuentaDigital(nombre: datos.nombre, tipo: datos.tipo),
      );
      if (!mounted) return;

      final controller = TextEditingController(text: _textoMonto(datos.saldo));
      setState(() {
        _cuentas = [
          ..._cuentas,
          CuentaDigital(id: id, nombre: datos.nombre, tipo: datos.tipo),
        ];
        _montoCtrl[id] = controller;
      });
    } catch (error) {
      if (!mounted) return;
      showCustomSnackBar(
        context: context,
        mensaje: 'No se pudo agregar la cuenta: $error',
        isError: true,
      );
    }
  }

  Future<void> _editarCuenta(CuentaDigital cuenta) async {
    final id = cuenta.id;
    if (id == null) return;

    final datos = await showDialog<_DatosCuenta>(
      context: context,
      builder: (_) =>
          _CuentaDigitalDialog(cuenta: cuenta, saldoInicial: _monto(id)),
    );
    if (datos == null || !mounted) return;

    try {
      await ref
          .read(cuentaDigitalRepositoryProvider)
          .update(cuenta.copyWith(nombre: datos.nombre, tipo: datos.tipo));
      if (!mounted) return;

      _montoCtrl[id]?.text = _textoMonto(datos.saldo);
      setState(() {
        _cuentas = _cuentas
            .map(
              (actual) => actual.id == id
                  ? actual.copyWith(nombre: datos.nombre, tipo: datos.tipo)
                  : actual,
            )
            .toList();
      });
    } catch (error) {
      if (!mounted) return;
      showCustomSnackBar(
        context: context,
        mensaje: 'No se pudo editar la cuenta: $error',
        isError: true,
      );
    }
  }

  Future<void> _eliminarCuenta(CuentaDigital cuenta) async {
    final id = cuenta.id;
    if (id == null) return;

    final confirmado = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Eliminar cuenta'),
        content: Text(
          '¿Quieres quitar "${cuenta.nombre}" de las cuentas digitales?\n\n'
          'Los cierres anteriores conservarán el saldo que tenían registrado.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
    if (confirmado != true || !mounted) return;

    try {
      await ref.read(cuentaDigitalRepositoryProvider).delete(id);
      if (!mounted) return;
      _montoCtrl.remove(id)?.dispose();
      setState(() {
        _cuentas = _cuentas.where((actual) => actual.id != id).toList();
      });
    } catch (error) {
      if (!mounted) return;
      showCustomSnackBar(
        context: context,
        mensaje: 'No se pudo eliminar la cuenta: $error',
        isError: true,
      );
    }
  }

  // ---------------------------------------------------------------------------
  // Movimientos de efectivo
  // ---------------------------------------------------------------------------

  Future<void> _agregarMovimiento() async {
    if (_soloLectura) return;
    final datos = await showDialog<_DatosMovimiento>(
      context: context,
      builder: (_) => const _MovimientoDialog(),
    );
    if (datos == null || !mounted) return;

    setState(() {
      _movimientos.add(
        CajaMovimiento(
          idCaja: 0,
          tipo: datos.tipo,
          monto: datos.monto,
          nota: datos.nota,
        ),
      );
    });
  }

  void _eliminarMovimiento(int indice) {
    if (_soloLectura || indice < 0 || indice >= _movimientos.length) return;
    setState(() => _movimientos.removeAt(indice));
  }

  // ---------------------------------------------------------------------------
  // Exportación
  // ---------------------------------------------------------------------------

  Future<void> _exportarPdf() async {
    try {
      final bytes = await generarCierreCajaPdf(
        fecha: _fecha,
        resumen: _resumen,
        base: _base,
        fondoInicial: _parseMonto(_fondoCtrl.text),
        totalIngresos: _totalIngresos,
        totalRetiros: _totalRetiros,
        totalGastos: _totalGastos,
        esperado: _esperado,
        totalEfectivo: _totalEfectivo,
        totalDigital: _totalDigital,
        totalContado: _totalContado,
        diferencia: _totalContado - _esperado,
        bloqueada: _bloqueada,
        motivoDiferencia: _motivoDiferenciaCtrl.text,
        notas: _notasCtrl.text,
        cantidades: {for (final d in denominacionesCaja) d: _cantidad(d)},
        cuentas: _cuentas,
        montoCuenta: (id) => _monto(id),
        movimientos: List.of(_movimientos),
      );

      await Printing.layoutPdf(
        name: 'cierre_caja_${fechaCajaIso(_fecha)}.pdf',
        onLayout: (_) async => bytes,
      );
    } catch (error) {
      if (!mounted) return;
      showCustomSnackBar(
        context: context,
        mensaje: 'No se pudo generar el PDF: $error',
        isError: true,
      );
    }
  }

  Future<void> _exportarCsv() async {
    try {
      final csv = _generarCsv();
      final uri = await FilePicker.saveFile(
        fileName: 'cierre_caja_${fechaCajaIso(_fecha)}.csv',
        bytes: Uint8List.fromList(utf8.encode('\uFEFF$csv')),
        mimeType: 'text/csv',
        dialogTitle: 'Guardar cierre de caja',
      );
      if (!mounted || uri == null) return;
      showCustomSnackBar(
        context: context,
        mensaje: 'Cierre exportado correctamente',
      );
    } catch (error) {
      if (!mounted) return;
      showCustomSnackBar(
        context: context,
        mensaje: 'No se pudo exportar el cierre: $error',
        isError: true,
      );
    }
  }

  String _generarCsv() {
    final filas = <List<Object?>>[
      ['Cierre de caja', fechaCajaIso(_fecha)],
      [
        'Estado',
        _bloqueada
            ? 'Bloqueado'
            : (_esperadoGuardado != null ? 'Guardado' : 'Sin guardar'),
      ],
      ['Base de validación', _base.etiqueta],
      ['Ventas del día', _csvNumero(_resumen.totalVentas)],
      ['Cobros del día', _csvNumero(_resumen.totalAbonos)],
      ['Fondo de caja', _csvNumero(_parseMonto(_fondoCtrl.text))],
      ['Ingresos de efectivo', _csvNumero(_totalIngresos)],
      ['Retiros', _csvNumero(_totalRetiros)],
      ['Gastos', _csvNumero(_totalGastos)],
      ['Esperado en caja', _csvNumero(_esperado)],
      ['Efectivo contado', _csvNumero(_totalEfectivo)],
      ['Cuentas digitales', _csvNumero(_totalDigital)],
      ['Total en caja', _csvNumero(_totalContado)],
      ['Diferencia', _csvNumero(_totalContado - _esperado)],
      ['Motivo diferencia', _motivoDiferenciaCtrl.text],
      ['Notas', _notasCtrl.text],
      const [],
      ['Efectivo por denominación'],
      ['Denominación', 'Cantidad', 'Subtotal'],
      for (final denominacion in denominacionesCaja)
        [
          denominacion,
          _cantidad(denominacion),
          _csvNumero((denominacion * _cantidad(denominacion)).toDouble()),
        ],
      const [],
      ['Cuentas digitales'],
      ['Cuenta', 'Tipo', 'Saldo'],
      for (final cuenta in _cuentas)
        [
          cuenta.nombre,
          cuenta.tipo.etiqueta,
          _csvNumero(_monto(cuenta.id ?? 0)),
        ],
      const [],
      ['Movimientos de efectivo'],
      ['Tipo', 'Monto', 'Nota'],
      for (final movimiento in _movimientos)
        [
          movimiento.tipo.etiqueta,
          _csvNumero(movimiento.monto),
          movimiento.nota ?? '',
        ],
    ];

    return filas.map((fila) => fila.map(_csvCampo).join(',')).join('\r\n');
  }

  // ---------------------------------------------------------------------------
  // Utilidades de estado
  // ---------------------------------------------------------------------------

  Future<void> _cambiarFecha(DateTime nueva) async {
    final fecha = soloFecha(nueva);
    if (fecha == _fecha) return;
    setState(() => _fecha = fecha);
    await _cargar();
  }

  Future<void> _elegirFecha() async {
    final elegida = await showDatePicker(
      context: context,
      initialDate: _fecha,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
      helpText: 'Fecha del cierre',
    );
    if (elegida != null) await _cambiarFecha(elegida);
  }

  Future<void> _limpiarConteo() async {
    if (_soloLectura) return;
    final confirmado = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Limpiar conteo'),
        content: const Text(
          'Se pondrán en cero las cantidades y los saldos de las cuentas. '
          'El cierre guardado no se modifica hasta que presiones Guardar.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Limpiar'),
          ),
        ],
      ),
    );
    if (confirmado != true || !mounted) return;

    setState(() {
      for (final controller in _cantidadCtrl.values) {
        controller.clear();
      }
      for (final controller in _montoCtrl.values) {
        controller.clear();
      }
    });
  }

  int _cantidad(int denominacion) {
    return _parseCantidad(_cantidadCtrl[denominacion]?.text ?? '');
  }

  double _monto(int idCuenta) {
    return _parseMonto(_montoCtrl[idCuenta]?.text ?? '');
  }

  double get _totalEfectivo {
    return denominacionesCaja.fold<double>(
      0,
      (total, denominacion) => total + denominacion * _cantidad(denominacion),
    );
  }

  double get _totalDigital {
    return _cuentas.fold<double>(
      0,
      (total, cuenta) => total + _monto(cuenta.id ?? 0),
    );
  }

  double get _totalContado => _totalEfectivo + _totalDigital;

  double get _totalIngresos {
    return _movimientos
        .where((movimiento) => movimiento.tipo == TipoMovimientoCaja.ingreso)
        .fold<double>(0, (total, movimiento) => total + movimiento.monto);
  }

  double get _totalRetiros {
    return _movimientos
        .where((movimiento) => movimiento.tipo == TipoMovimientoCaja.retiro)
        .fold<double>(0, (total, movimiento) => total + movimiento.monto);
  }

  double get _totalGastos {
    return _movimientos
        .where((movimiento) => movimiento.tipo == TipoMovimientoCaja.gasto)
        .fold<double>(0, (total, movimiento) => total + movimiento.monto);
  }

  double get _totalMovimientos => _totalIngresos - _totalRetiros - _totalGastos;

  /// Monto contra el que se compara el total contado.
  double get _esperado {
    final baseMonto = _base == BaseValidacionCaja.ventas
        ? _resumen.totalVentas
        : _resumen.totalAbonos;
    return baseMonto + _parseMonto(_fondoCtrl.text) + _totalMovimientos;
  }

  /// Cambia la cantidad de una denominación con los botones + y -.
  void _ajustarCantidad(int denominacion, int delta) {
    if (_soloLectura) return;
    final controller = _cantidadCtrl[denominacion];
    if (controller == null) return;
    final nueva = (_cantidad(denominacion) + delta).clamp(0, 999999);
    controller.text = nueva == 0 ? '' : '$nueva';
    setState(() {});
  }

  // ---------------------------------------------------------------------------
  // Interfaz
  // ---------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        // En teléfonos el drawer es modal y necesita un botón visible; en
        // pantallas grandes la navegación ya está en la barra lateral.
        leading: AppLayout.isCompact(context)
            ? Builder(
                builder: (context) => IconButton(
                  tooltip: 'Abrir menú',
                  icon: const Icon(Icons.menu_rounded),
                  onPressed: () => Scaffold.of(context).openDrawer(),
                ),
              )
            : null,
        title: const Text('Caja'),
        actions: [
          IconButton(
            tooltip: 'Imprimir / guardar PDF',
            icon: const Icon(Icons.print_rounded),
            onPressed: _exportarPdf,
          ),
          IconButton(
            tooltip: 'Exportar cierre (CSV)',
            icon: const Icon(Icons.file_download_rounded),
            onPressed: _exportarCsv,
          ),
          IconButton(
            tooltip: 'Historial de cierres',
            icon: const Icon(Icons.history_rounded),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const HistorialCajaPage()),
              );
            },
          ),
          const OptionsMenuButton(),
        ],
      ),
      drawer: appDrawerFor(context),
      body: ResponsivePageBody(
        maxWidth: 1000,
        child: _cargando
            ? const Center(child: CircularProgressIndicator())
            : _error != null
            ? ErrorView(
                message: 'No se pudo cargar la caja',
                description: _error,
                onRetry: _cargar,
              )
            : RefreshIndicator(
                onRefresh: _cargar,
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
                  children: [
                    _CabeceraFecha(
                      fecha: _fecha,
                      tieneCierre: _esperadoGuardado != null,
                      bloqueada: _bloqueada,
                      onAnterior: () => _cambiarFecha(
                        _fecha.subtract(const Duration(days: 1)),
                      ),
                      onSiguiente: () =>
                          _cambiarFecha(_fecha.add(const Duration(days: 1))),
                      onElegir: _elegirFecha,
                      onHoy: () => _cambiarFecha(DateTime.now()),
                    ),
                    if (_bloqueada) ...[
                      const SizedBox(height: 12),
                      _AvisoCierreBloqueado(onDesbloquear: _desbloquear),
                    ],
                    const SizedBox(height: 16),
                    _ResumenVentas(resumen: _resumen),
                    const SizedBox(height: 20),
                    const _TituloSeccion(
                      icon: Icons.savings_rounded,
                      titulo: 'Fondo de caja',
                      subtitulo:
                          'Efectivo con el que abriste el día, antes de vender.',
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: cs.surfaceContainerHighest,
                        borderRadius: AppRadius.lgCircular,
                      ),
                      child: TextField(
                        key: const Key('caja_fondo_inicial'),
                        controller: _fondoCtrl,
                        readOnly: _soloLectura,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(
                            RegExp(r'^\d*[.,]?\d{0,2}'),
                          ),
                        ],
                        textAlign: TextAlign.right,
                        onChanged: (_) => setState(() {}),
                        decoration: InputDecoration(
                          isDense: true,
                          labelText: 'Fondo inicial',
                          prefixText: '${AppMoneda.simbolo} ',
                          hintText: '0',
                          helperText: _soloLectura
                              ? 'Cierre bloqueado'
                              : 'Déjalo en 0 si empiezas la caja sin efectivo.',
                          border: OutlineInputBorder(
                            borderRadius: AppRadius.smCircular,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    _TituloSeccion(
                      icon: Icons.payments_rounded,
                      titulo: 'Efectivo',
                      subtitulo: 'Cuenta los billetes y monedas que tienes.',
                      accion: TextButton.icon(
                        onPressed: _soloLectura ? null : _limpiarConteo,
                        icon: const Icon(Icons.restart_alt_rounded, size: 18),
                        label: const Text('Limpiar'),
                      ),
                    ),
                    const SizedBox(height: 8),
                    _TablaDenominaciones(
                      total: _totalEfectivo,
                      cantidadCtrl: _cantidadCtrl,
                      cantidad: _cantidad,
                      soloLectura: _soloLectura,
                      onAjustar: _ajustarCantidad,
                      onCambio: (_) => setState(() {}),
                    ),
                    const SizedBox(height: 20),
                    _TituloSeccion(
                      icon: Icons.swap_vert_rounded,
                      titulo: 'Movimientos de efectivo',
                      subtitulo:
                          'Retiros, gastos o ingresos que no son ventas ni abonos.',
                      accion: TextButton.icon(
                        onPressed: _soloLectura ? null : _agregarMovimiento,
                        icon: const Icon(Icons.add_rounded, size: 18),
                        label: const Text('Agregar'),
                      ),
                    ),
                    const SizedBox(height: 8),
                    if (_movimientos.isEmpty)
                      _MovimientosVacios(soloLectura: _soloLectura)
                    else
                      for (var i = 0; i < _movimientos.length; i++) ...[
                        _MovimientoCard(
                          movimiento: _movimientos[i],
                          onEliminar: _soloLectura
                              ? null
                              : () => _eliminarMovimiento(i),
                        ),
                        const SizedBox(height: 8),
                      ],
                    const SizedBox(height: 20),
                    _TituloSeccion(
                      icon: Icons.account_balance_rounded,
                      titulo: 'Cuentas digitales',
                      subtitulo:
                          'Bancos, tarjetas y billeteras con su saldo del día.',
                      accion: TextButton.icon(
                        onPressed: _soloLectura ? null : _agregarCuenta,
                        icon: const Icon(Icons.add_rounded, size: 18),
                        label: const Text('Agregar'),
                      ),
                    ),
                    const SizedBox(height: 8),
                    if (_cuentas.isEmpty)
                      _CuentasVacias(
                        soloLectura: _soloLectura,
                        onAgregar: _agregarCuenta,
                      )
                    else
                      for (final cuenta in _cuentas) ...[
                        _CuentaDigitalCard(
                          cuenta: cuenta,
                          controller: _montoCtrl[cuenta.id],
                          soloLectura: _soloLectura,
                          onChanged: (_) => setState(() {}),
                          onEditar: () => _editarCuenta(cuenta),
                          onEliminar: () => _eliminarCuenta(cuenta),
                        ),
                        const SizedBox(height: 8),
                      ],
                    const SizedBox(height: 12),
                    _ValidadorCaja(
                      resumen: _resumen,
                      base: _base,
                      soloLectura: _soloLectura,
                      onBaseChanged: (base) => setState(() => _base = base),
                      esperado: _esperado,
                      fondoInicial: _parseMonto(_fondoCtrl.text),
                      totalIngresos: _totalIngresos,
                      totalRetiros: _totalRetiros,
                      totalGastos: _totalGastos,
                      totalEfectivo: _totalEfectivo,
                      totalDigital: _totalDigital,
                      totalContado: _totalContado,
                      esperadoGuardado: _esperadoGuardado,
                      motivoDiferenciaController: _motivoDiferenciaCtrl,
                    ),
                    const SizedBox(height: 16),
                    if ((_totalContado - _esperado).abs() >= 0.005) ...[
                      TextField(
                        key: const Key('caja_motivo_diferencia'),
                        controller: _motivoDiferenciaCtrl,
                        readOnly: _soloLectura,
                        minLines: 2,
                        maxLines: 3,
                        textCapitalization: TextCapitalization.sentences,
                        onChanged: (_) => setState(() {}),
                        decoration: InputDecoration(
                          labelText: 'Motivo de la diferencia *',
                          hintText:
                              'Ej: vuelto mal entregado, retiro sin registrar...',
                          helperText:
                              'Obligatorio cuando hay diferencia entre esperado y contado.',
                          border: OutlineInputBorder(
                            borderRadius: AppRadius.smCircular,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
                    TextField(
                      controller: _notasCtrl,
                      readOnly: _soloLectura,
                      minLines: 2,
                      maxLines: 4,
                      textCapitalization: TextCapitalization.sentences,
                      decoration: InputDecoration(
                        labelText: 'Notas del cierre (opcional)',
                        hintText:
                            'Ej: retiro de efectivo, faltante por vuelto...',
                        border: OutlineInputBorder(
                          borderRadius: AppRadius.smCircular,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    if (_bloqueada)
                      SizedBox(
                        height: 52,
                        child: FilledButton.tonalIcon(
                          onPressed: _desbloquear,
                          icon: const Icon(Icons.lock_open_rounded),
                          label: const Text('Desbloquear para editar'),
                        ),
                      )
                    else
                      SizedBox(
                        height: 52,
                        child: FilledButton.icon(
                          onPressed: _guardando ? null : _guardar,
                          icon: _guardando
                              ? SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: cs.onPrimary,
                                  ),
                                )
                              : const Icon(Icons.save_rounded),
                          label: Text(
                            _guardando
                                ? 'Guardando...'
                                : 'Guardar cierre de caja',
                          ),
                        ),
                      ),
                    const SizedBox(height: 8),
                    Text(
                      'El esperado incluye la base seleccionada, el fondo de caja '
                      'y los movimientos de efectivo.',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: cs.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}

// ═════════════════════════════════════════════════════════════════════════════
// Cabecera y resumen
// ═════════════════════════════════════════════════════════════════════════════

class _CabeceraFecha extends StatelessWidget {
  const _CabeceraFecha({
    required this.fecha,
    required this.tieneCierre,
    required this.bloqueada,
    required this.onAnterior,
    required this.onSiguiente,
    required this.onElegir,
    required this.onHoy,
  });

  final DateTime fecha;
  final bool tieneCierre;
  final bool bloqueada;
  final VoidCallback onAnterior;
  final VoidCallback onSiguiente;
  final VoidCallback onElegir;
  final VoidCallback onHoy;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final etiqueta = DateFormat(
      "EEEE d 'de' MMMM 'de' yyyy",
      'es',
    ).format(fecha);
    final esHoy = soloFecha(DateTime.now()) == fecha;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cs.primaryContainer,
        borderRadius: AppRadius.lgCircular,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.account_balance_wallet_rounded,
                color: cs.onPrimaryContainer,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Cierre de caja',
                  style: tt.titleMedium?.copyWith(
                    color: cs.onPrimaryContainer,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              if (tieneCierre || bloqueada)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: cs.onPrimaryContainer.withAlpha(30),
                    borderRadius: AppRadius.xsCircular,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        bloqueada
                            ? Icons.lock_rounded
                            : Icons.check_circle_rounded,
                        size: 14,
                        color: cs.onPrimaryContainer,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        bloqueada ? 'Bloqueado' : 'Guardado',
                        style: tt.labelSmall?.copyWith(
                          color: cs.onPrimaryContainer,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              IconButton(
                tooltip: 'Día anterior',
                onPressed: onAnterior,
                icon: const Icon(Icons.chevron_left_rounded),
                color: cs.onPrimaryContainer,
              ),
              Expanded(
                child: InkWell(
                  onTap: onElegir,
                  borderRadius: AppRadius.smCircular,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Column(
                      children: [
                        Text(
                          etiqueta,
                          textAlign: TextAlign.center,
                          style: tt.titleSmall?.copyWith(
                            color: cs.onPrimaryContainer,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        if (!esHoy)
                          Text(
                            'Toca para elegir otra fecha',
                            style: tt.bodySmall?.copyWith(
                              color: cs.onPrimaryContainer.withAlpha(180),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
              IconButton(
                tooltip: 'Día siguiente',
                onPressed: onSiguiente,
                icon: const Icon(Icons.chevron_right_rounded),
                color: cs.onPrimaryContainer,
              ),
            ],
          ),
          if (!esHoy)
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: onHoy,
                style: TextButton.styleFrom(
                  foregroundColor: cs.onPrimaryContainer,
                  visualDensity: VisualDensity.compact,
                ),
                icon: const Icon(Icons.today_rounded, size: 18),
                label: const Text('Ir a hoy'),
              ),
            ),
        ],
      ),
    );
  }
}

/// Aviso para indicar que el cierre está guardado y no se puede editar.
class _AvisoCierreBloqueado extends StatelessWidget {
  const _AvisoCierreBloqueado({required this.onDesbloquear});

  final VoidCallback onDesbloquear;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: cs.tertiaryContainer,
        borderRadius: AppRadius.lgCircular,
      ),
      child: Row(
        children: [
          Icon(Icons.lock_rounded, color: cs.onTertiaryContainer),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Este cierre está guardado y bloqueado. Desbloquéalo para '
              'corregir el conteo o los movimientos.',
              style: tt.bodySmall?.copyWith(color: cs.onTertiaryContainer),
            ),
          ),
          const SizedBox(width: 8),
          TextButton(
            onPressed: onDesbloquear,
            style: TextButton.styleFrom(
              foregroundColor: cs.onTertiaryContainer,
              visualDensity: VisualDensity.compact,
            ),
            child: const Text('Desbloquear'),
          ),
        ],
      ),
    );
  }
}

class _ResumenVentas extends StatelessWidget {
  const _ResumenVentas({required this.resumen});
  final ResumenVentasDia resumen;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cs.surfaceContainerHighest,
        borderRadius: AppRadius.lgCircular,
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: cs.primaryContainer,
              borderRadius: AppRadius.mdCircular,
            ),
            child: Icon(
              Icons.point_of_sale_rounded,
              color: cs.onPrimaryContainer,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Ventas del día',
                  style: tt.labelLarge?.copyWith(
                    color: cs.onSurfaceVariant,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  moneda(resumen.totalVentas),
                  style: tt.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '${resumen.numVentas} venta${resumen.numVentas == 1 ? '' : 's'}'
                  ' · Abonos recibidos: ${moneda(resumen.totalAbonos)}',
                  style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TituloSeccion extends StatelessWidget {
  const _TituloSeccion({
    required this.icon,
    required this.titulo,
    required this.subtitulo,
    this.accion,
  });

  final IconData icon;
  final String titulo;
  final String subtitulo;
  final Widget? accion;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: cs.primary),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                titulo,
                style: tt.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              Text(
                subtitulo,
                style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
              ),
            ],
          ),
        ),
        ?accion,
      ],
    );
  }
}

// ═════════════════════════════════════════════════════════════════════════════
// Efectivo
// ═════════════════════════════════════════════════════════════════════════════

class _TablaDenominaciones extends StatelessWidget {
  const _TablaDenominaciones({
    required this.total,
    required this.cantidadCtrl,
    required this.cantidad,
    required this.soloLectura,
    required this.onAjustar,
    required this.onCambio,
  });

  final double total;
  final Map<int, TextEditingController> cantidadCtrl;
  final int Function(int denominacion) cantidad;
  final bool soloLectura;
  final void Function(int denominacion, int delta) onAjustar;
  final ValueChanged<String> onCambio;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Container(
      decoration: BoxDecoration(
        color: cs.surfaceContainerHighest,
        borderRadius: AppRadius.lgCircular,
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
            child: Row(
              children: [
                SizedBox(
                  width: 84,
                  child: Text(
                    'Denominación',
                    style: tt.labelSmall?.copyWith(
                      color: cs.onSurfaceVariant,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Expanded(
                  child: Text(
                    'Cantidad',
                    textAlign: TextAlign.center,
                    style: tt.labelSmall?.copyWith(
                      color: cs.onSurfaceVariant,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                SizedBox(
                  width: 84,
                  child: Text(
                    'Subtotal',
                    textAlign: TextAlign.right,
                    style: tt.labelSmall?.copyWith(
                      color: cs.onSurfaceVariant,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
          for (final denominacion in denominacionesCaja)
            _FilaDenominacion(
              denominacion: denominacion,
              controller: cantidadCtrl[denominacion],
              cantidad: cantidad(denominacion),
              soloLectura: soloLectura,
              onAjustar: (delta) => onAjustar(denominacion, delta),
              onChanged: onCambio,
            ),
          Divider(height: 1, color: cs.outlineVariant),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Text(
                  'Total efectivo',
                  style: tt.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                Text(
                  moneda(total),
                  style: tt.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: cs.primary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FilaDenominacion extends StatelessWidget {
  const _FilaDenominacion({
    required this.denominacion,
    required this.controller,
    required this.cantidad,
    required this.soloLectura,
    required this.onAjustar,
    required this.onChanged,
  });

  final int denominacion;
  final TextEditingController? controller;
  final int cantidad;
  final bool soloLectura;
  final ValueChanged<int> onAjustar;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final subtotal = denominacion * cantidad;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: LayoutBuilder(
        builder: (context, constraints) {
          // En teléfonos angostos se reducen las columnas fijas para que los
          // botones y el campo de cantidad quepan sin desbordarse.
          final bool compacto = constraints.maxWidth < 350;
          final double anchoMonto = compacto ? 64 : 84;
          final double anchoCampo = compacto ? 56 : 80;
          final double separacion = compacto ? 4 : 8;

          return Row(
            children: [
              SizedBox(
                width: anchoMonto,
                child: Text(
                  moneda(denominacion),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: tt.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
                ),
              ),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _BotonContador(
                      icon: Icons.remove_rounded,
                      tooltip: 'Quitar $denominacion',
                      onPressed: !soloLectura && cantidad > 0
                          ? () => onAjustar(-1)
                          : null,
                    ),
                    SizedBox(width: separacion),
                    SizedBox(
                      width: anchoCampo,
                      child: TextField(
                        key: Key('caja_cantidad_$denominacion'),
                        controller: controller,
                        readOnly: soloLectura,
                        textAlign: TextAlign.center,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        onChanged: onChanged,
                        decoration: const InputDecoration(
                          isDense: true,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 9,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: AppRadius.mdCircular,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: separacion),
                    _BotonContador(
                      icon: Icons.add_rounded,
                      tooltip: 'Agregar $denominacion',
                      onPressed: soloLectura ? null : () => onAjustar(1),
                      destacado: true,
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: anchoMonto,
                child: Text(
                  moneda(subtotal),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.right,
                  style: tt.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: subtotal > 0 ? cs.onSurface : cs.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _BotonContador extends StatelessWidget {
  const _BotonContador({
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.destacado = false,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback? onPressed;

  /// El botón de sumar usa el énfasis principal; el de restar queda tonal.
  final bool destacado;

  @override
  Widget build(BuildContext context) {
    return M3EIconButton(
      icon: Icon(icon),
      tooltip: tooltip,
      onPressed: onPressed,
      variant: destacado
          ? M3EIconButtonVariant.filled
          : M3EIconButtonVariant.tonal,
      size: M3EIconButtonSize.xs,
      shape: M3EIconButtonShapeVariant.round,
      visualSize: const Size(36, 36),
      inflateHitTarget: false,
      haptic: M3EHapticFeedback.light,
    );
  }
}

// ═════════════════════════════════════════════════════════════════════════════
// Movimientos de efectivo
// ═════════════════════════════════════════════════════════════════════════════

class _MovimientosVacios extends StatelessWidget {
  const _MovimientosVacios({required this.soloLectura});

  final bool soloLectura;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cs.surfaceContainerHighest,
        borderRadius: AppRadius.lgCircular,
        border: Border.all(color: cs.outlineVariant),
      ),
      child: Column(
        children: [
          Icon(Icons.swap_vert_rounded, color: cs.onSurfaceVariant),
          const SizedBox(height: 8),
          Text(
            'Sin movimientos de efectivo',
            style: tt.titleSmall,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            soloLectura
                ? 'Este cierre no registró ingresos, retiros ni gastos.'
                : 'Agrega retiros, gastos o ingresos que no sean ventas ni '
                      'abonos.',
            style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _MovimientoCard extends StatelessWidget {
  const _MovimientoCard({required this.movimiento, required this.onEliminar});

  final CajaMovimiento movimiento;
  final VoidCallback? onEliminar;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final esIngreso = movimiento.tipo == TipoMovimientoCaja.ingreso;
    final color = switch (movimiento.tipo) {
      TipoMovimientoCaja.ingreso => Colors.green.shade700,
      TipoMovimientoCaja.retiro => cs.tertiary,
      TipoMovimientoCaja.gasto => cs.error,
    };

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: cs.surfaceContainerHighest,
        borderRadius: AppRadius.lgCircular,
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: color.withAlpha(30),
            child: Icon(
              _iconoMovimiento(movimiento.tipo),
              size: 20,
              color: color,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  movimiento.tipo.etiqueta,
                  style: tt.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                ),
                if ((movimiento.nota ?? '').isNotEmpty)
                  Text(
                    movimiento.nota!,
                    style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '${esIngreso ? '+' : '-'} ${moneda(movimiento.monto)}',
            style: tt.titleSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
          if (onEliminar != null) ...[
            const SizedBox(width: 4),
            IconButton(
              tooltip: 'Eliminar movimiento',
              onPressed: onEliminar,
              visualDensity: VisualDensity.compact,
              icon: const Icon(Icons.delete_outline_rounded, size: 20),
            ),
          ],
        ],
      ),
    );
  }
}

IconData _iconoMovimiento(TipoMovimientoCaja tipo) {
  return switch (tipo) {
    TipoMovimientoCaja.ingreso => Icons.add_circle_outline_rounded,
    TipoMovimientoCaja.retiro => Icons.arrow_upward_rounded,
    TipoMovimientoCaja.gasto => Icons.arrow_downward_rounded,
  };
}

class _DatosMovimiento {
  const _DatosMovimiento({required this.tipo, required this.monto, this.nota});

  final TipoMovimientoCaja tipo;
  final double monto;
  final String? nota;
}

class _MovimientoDialog extends StatefulWidget {
  const _MovimientoDialog();

  @override
  State<_MovimientoDialog> createState() => _MovimientoDialogState();
}

class _MovimientoDialogState extends State<_MovimientoDialog> {
  final TextEditingController _montoCtrl = TextEditingController();
  final TextEditingController _notaCtrl = TextEditingController();
  TipoMovimientoCaja _tipo = TipoMovimientoCaja.retiro;
  String? _errorMonto;

  @override
  void dispose() {
    _montoCtrl.dispose();
    _notaCtrl.dispose();
    super.dispose();
  }

  void _guardar() {
    final monto = _parseMonto(_montoCtrl.text);
    if (monto <= 0) {
      setState(() => _errorMonto = 'Escribe un monto mayor a 0');
      return;
    }
    final nota = _notaCtrl.text.trim();
    Navigator.pop(
      context,
      _DatosMovimiento(
        tipo: _tipo,
        monto: monto,
        nota: nota.isEmpty ? null : nota,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Agregar movimiento'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            DropdownButtonFormField<TipoMovimientoCaja>(
              initialValue: _tipo,
              decoration: InputDecoration(
                labelText: 'Tipo de movimiento',
                border: OutlineInputBorder(borderRadius: AppRadius.smCircular),
              ),
              items: [
                for (final tipo in TipoMovimientoCaja.values)
                  DropdownMenuItem(value: tipo, child: Text(tipo.etiqueta)),
              ],
              onChanged: (tipo) {
                if (tipo != null) setState(() => _tipo = tipo);
              },
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _montoCtrl,
              autofocus: true,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'^\d*[.,]?\d{0,2}')),
              ],
              textAlign: TextAlign.right,
              decoration: InputDecoration(
                labelText: 'Monto',
                prefixText: '${AppMoneda.simbolo} ',
                hintText: '0',
                errorText: _errorMonto,
                border: OutlineInputBorder(borderRadius: AppRadius.smCircular),
              ),
              onChanged: (_) {
                if (_errorMonto != null) {
                  setState(() => _errorMonto = null);
                }
              },
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _notaCtrl,
              textCapitalization: TextCapitalization.sentences,
              maxLength: 120,
              decoration: InputDecoration(
                labelText: 'Nota (opcional)',
                hintText: 'Ej: retiro para depósito',
                border: OutlineInputBorder(borderRadius: AppRadius.smCircular),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        FilledButton(onPressed: _guardar, child: const Text('Agregar')),
      ],
    );
  }
}

// ═════════════════════════════════════════════════════════════════════════════
// Cuentas digitales
// ═════════════════════════════════════════════════════════════════════════════

class _CuentasVacias extends StatelessWidget {
  const _CuentasVacias({required this.soloLectura, required this.onAgregar});

  final bool soloLectura;
  final VoidCallback onAgregar;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cs.surfaceContainerHighest,
        borderRadius: AppRadius.lgCircular,
        border: Border.all(color: cs.outlineVariant),
      ),
      child: Column(
        children: [
          Icon(Icons.credit_card_off_rounded, color: cs.onSurfaceVariant),
          const SizedBox(height: 8),
          Text(
            'Todavía no hay cuentas digitales',
            style: tt.titleSmall,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            soloLectura
                ? 'Este cierre no tiene cuentas digitales registradas.'
                : 'Agrega un banco, tarjeta o billetera para incluir su saldo en el '
                      'cierre.',
            style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
            textAlign: TextAlign.center,
          ),
          if (!soloLectura) ...[
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: onAgregar,
              icon: const Icon(Icons.add_rounded),
              label: const Text('Agregar cuenta'),
            ),
          ],
        ],
      ),
    );
  }
}

class _CuentaDigitalCard extends StatelessWidget {
  const _CuentaDigitalCard({
    required this.cuenta,
    required this.controller,
    required this.soloLectura,
    required this.onChanged,
    required this.onEditar,
    required this.onEliminar,
  });

  final CuentaDigital cuenta;
  final TextEditingController? controller;
  final bool soloLectura;
  final ValueChanged<String> onChanged;
  final VoidCallback onEditar;
  final VoidCallback onEliminar;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 16),
      decoration: BoxDecoration(
        color: cs.surfaceContainerHighest,
        borderRadius: AppRadius.lgCircular,
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: cs.primaryContainer,
                child: Icon(
                  _iconoCuenta(cuenta.tipo),
                  size: 20,
                  color: cs.onPrimaryContainer,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      cuenta.nombre,
                      style: tt.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      cuenta.tipo.etiqueta,
                      style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              if (!soloLectura)
                PopupMenuButton<_AccionCuenta>(
                  tooltip: 'Opciones de la cuenta',
                  onSelected: (accion) {
                    if (accion == _AccionCuenta.editar) {
                      onEditar();
                    } else {
                      onEliminar();
                    }
                  },
                  itemBuilder: (context) => const [
                    PopupMenuItem(
                      value: _AccionCuenta.editar,
                      child: ListTile(
                        leading: Icon(Icons.edit_rounded),
                        title: Text('Editar'),
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                    PopupMenuItem(
                      value: _AccionCuenta.eliminar,
                      child: ListTile(
                        leading: Icon(Icons.delete_outline_rounded),
                        title: Text('Eliminar'),
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ],
                ),
            ],
          ),
          const SizedBox(height: 8),
          TextField(
            controller: controller,
            readOnly: soloLectura,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'^\d*[.,]?\d{0,2}')),
            ],
            textAlign: TextAlign.right,
            onChanged: onChanged,
            decoration: InputDecoration(
              isDense: true,
              labelText: 'Saldo del día',
              prefixText: '${AppMoneda.simbolo} ',
              hintText: '0',
              border: OutlineInputBorder(borderRadius: AppRadius.smCircular),
            ),
          ),
        ],
      ),
    );
  }
}

enum _AccionCuenta { editar, eliminar }

IconData _iconoCuenta(TipoCuentaDigital tipo) {
  switch (tipo) {
    case TipoCuentaDigital.banco:
      return Icons.account_balance_rounded;
    case TipoCuentaDigital.tarjeta:
      return Icons.credit_card_rounded;
    case TipoCuentaDigital.billetera:
      return Icons.account_balance_wallet_rounded;
    case TipoCuentaDigital.otro:
      return Icons.payments_rounded;
  }
}

class _DatosCuenta {
  const _DatosCuenta({
    required this.nombre,
    required this.tipo,
    required this.saldo,
  });

  final String nombre;
  final TipoCuentaDigital tipo;
  final double saldo;
}

class _CuentaDigitalDialog extends StatefulWidget {
  const _CuentaDigitalDialog({this.cuenta, this.saldoInicial = 0});

  final CuentaDigital? cuenta;
  final double saldoInicial;

  @override
  State<_CuentaDigitalDialog> createState() => _CuentaDigitalDialogState();
}

class _CuentaDigitalDialogState extends State<_CuentaDigitalDialog> {
  late final TextEditingController _nombreCtrl;
  late final TextEditingController _saldoCtrl;
  late TipoCuentaDigital _tipo;
  String? _errorNombre;

  bool get _editando => widget.cuenta != null;

  @override
  void initState() {
    super.initState();
    _nombreCtrl = TextEditingController(text: widget.cuenta?.nombre ?? '');
    _tipo = widget.cuenta?.tipo ?? TipoCuentaDigital.banco;
    _saldoCtrl = TextEditingController(text: _textoMonto(widget.saldoInicial));
  }

  @override
  void dispose() {
    _nombreCtrl.dispose();
    _saldoCtrl.dispose();
    super.dispose();
  }

  void _guardar() {
    final nombre = _nombreCtrl.text.trim();
    if (nombre.isEmpty) {
      setState(() => _errorNombre = 'Escribe un nombre para la cuenta');
      return;
    }
    Navigator.pop(
      context,
      _DatosCuenta(
        nombre: nombre,
        tipo: _tipo,
        saldo: _parseMonto(_saldoCtrl.text),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(_editando ? 'Editar cuenta' : 'Agregar cuenta digital'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _nombreCtrl,
              autofocus: true,
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(
                labelText: 'Nombre',
                hintText: 'Ej: Banco Estado, Tarjeta débito...',
                errorText: _errorNombre,
                border: OutlineInputBorder(borderRadius: AppRadius.smCircular),
              ),
              onChanged: (_) {
                if (_errorNombre != null) {
                  setState(() => _errorNombre = null);
                }
              },
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<TipoCuentaDigital>(
              initialValue: _tipo,
              decoration: InputDecoration(
                labelText: 'Tipo de cuenta',
                border: OutlineInputBorder(borderRadius: AppRadius.smCircular),
              ),
              items: [
                for (final tipo in TipoCuentaDigital.values)
                  DropdownMenuItem(value: tipo, child: Text(tipo.etiqueta)),
              ],
              onChanged: (tipo) {
                if (tipo != null) setState(() => _tipo = tipo);
              },
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _saldoCtrl,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'^\d*[.,]?\d{0,2}')),
              ],
              textAlign: TextAlign.right,
              decoration: InputDecoration(
                labelText: 'Saldo del día',
                prefixText: '${AppMoneda.simbolo} ',
                hintText: '0',
                border: OutlineInputBorder(borderRadius: AppRadius.smCircular),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: _guardar,
          child: Text(_editando ? 'Guardar cambios' : 'Agregar'),
        ),
      ],
    );
  }
}

// ═════════════════════════════════════════════════════════════════════════════
// Validador
// ═════════════════════════════════════════════════════════════════════════════

class _ValidadorCaja extends StatelessWidget {
  const _ValidadorCaja({
    required this.resumen,
    required this.base,
    required this.soloLectura,
    required this.onBaseChanged,
    required this.esperado,
    required this.fondoInicial,
    required this.totalIngresos,
    required this.totalRetiros,
    required this.totalGastos,
    required this.totalEfectivo,
    required this.totalDigital,
    required this.totalContado,
    required this.esperadoGuardado,
    required this.motivoDiferenciaController,
  });

  final ResumenVentasDia resumen;
  final BaseValidacionCaja base;
  final bool soloLectura;
  final ValueChanged<BaseValidacionCaja> onBaseChanged;
  final double esperado;
  final double fondoInicial;
  final double totalIngresos;
  final double totalRetiros;
  final double totalGastos;
  final double totalEfectivo;
  final double totalDigital;
  final double totalContado;
  final double? esperadoGuardado;
  final TextEditingController motivoDiferenciaController;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final diferencia = totalContado - esperado;
    final cuadrada = diferencia.abs() < 0.005;
    final sobra = diferencia > 0;
    final color = cuadrada
        ? Colors.green.shade700
        : (sobra ? Colors.green.shade700 : cs.error);
    final icono = cuadrada
        ? Icons.check_circle_rounded
        : (sobra ? Icons.trending_up_rounded : Icons.warning_amber_rounded);
    final contra = base == BaseValidacionCaja.ventas
        ? 'las ventas'
        : 'los cobros';
    final mensaje = cuadrada
        ? 'Caja cuadrada. El total coincide con $contra.'
        : sobra
        ? 'Sobran ${moneda(diferencia)} respecto a $contra.'
        : 'Faltan ${moneda(diferencia.abs())} respecto a $contra.';
    final esperadoEfectivo = (base == BaseValidacionCaja.ventas
            ? resumen.totalVentas
            : resumen.totalAbonosEfectivo) +
        fondoInicial +
        totalIngresos -
        totalRetiros -
        totalGastos;
    final esperadoDigital = base == BaseValidacionCaja.ventas
        ? 0.0
        : resumen.totalAbonosDigital;

    final valorEsperadoCambio =
        esperadoGuardado != null &&
        (esperadoGuardado! - esperado).abs() >= 0.005;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cs.surfaceContainerHighest,
        borderRadius: AppRadius.lgCircular,
        border: Border.all(color: cs.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.rule_rounded, color: cs.primary),
              const SizedBox(width: 8),
              Text(
                'Validación de caja',
                style: tt.titleMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: SegmentedButton<BaseValidacionCaja>(
              segments: const [
                ButtonSegment(
                  value: BaseValidacionCaja.ventas,
                  label: Text('Ventas'),
                  icon: Icon(Icons.receipt_long_rounded, size: 18),
                ),
                ButtonSegment(
                  value: BaseValidacionCaja.cobros,
                  label: Text('Cobros'),
                  icon: Icon(Icons.payments_rounded, size: 18),
                ),
              ],
              selected: {base},
              showSelectedIcon: false,
              onSelectionChanged: soloLectura
                  ? null
                  : (seleccion) {
                      if (seleccion.isNotEmpty) onBaseChanged(seleccion.first);
                    },
            ),
          ),
          const SizedBox(height: 12),
          _FilaTotal(
            label: base.etiqueta,
            valor: moneda(
              base == BaseValidacionCaja.ventas
                  ? resumen.totalVentas
                  : resumen.totalAbonos,
            ),
          ),
          if (base == BaseValidacionCaja.cobros) ...[
            _FilaTotal(label: 'Cobros en efectivo', valor: moneda(resumen.totalAbonosEfectivo)),
            _FilaTotal(label: 'Cobros en digital', valor: moneda(resumen.totalAbonosDigital)),
          ],
          _FilaTotal(label: 'Fondo de caja', valor: moneda(fondoInicial)),
          if (totalIngresos > 0)
            _FilaTotal(
              label: 'Ingresos de efectivo',
              valor: moneda(totalIngresos),
            ),
          if (totalRetiros > 0)
            _FilaTotal(label: 'Retiros', valor: '- ${moneda(totalRetiros)}'),
          if (totalGastos > 0)
            _FilaTotal(label: 'Gastos', valor: '- ${moneda(totalGastos)}'),
          Divider(height: 20, color: cs.outlineVariant),
          _FilaTotal(label: 'Esperado en caja', valor: moneda(esperado), destacado: true),
          if (base == BaseValidacionCaja.cobros) ...[
            _FilaTotal(label: 'Esperado efectivo', valor: moneda(esperadoEfectivo)),
            _FilaTotal(label: 'Esperado digital', valor: moneda(esperadoDigital)),
          ],
          _FilaTotal(label: 'Efectivo contado', valor: moneda(totalEfectivo)),
          _FilaTotal(label: 'Cuentas digitales', valor: moneda(totalDigital)),
          Divider(height: 20, color: cs.outlineVariant),
          _FilaTotal(
            label: 'Total en caja',
            valor: moneda(totalContado),
            destacado: true,
          ),
          _FilaTotal(
            label: 'Diferencia (contado - esperado)',
            valor: '${diferencia >= 0 ? '+' : '-'} ${moneda(diferencia.abs())}',
            destacado: true,
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withAlpha(28),
              borderRadius: AppRadius.mdCircular,
              border: Border.all(color: color.withAlpha(120)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(icono, color: color),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        cuadrada
                            ? 'Caja cuadrada'
                            : sobra
                            ? 'Dinero de más'
                            : 'Dinero de menos',
                        style: tt.titleSmall?.copyWith(
                          color: color,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        mensaje,
                        style: tt.bodySmall?.copyWith(color: color),
                      ),
                      if (valorEsperadoCambio) ...[
                        const SizedBox(height: 8),
                        Text(
                          'El valor esperado cambió desde el último guardado '
                          '(${moneda(esperadoGuardado!)}). Vuelve a guardar '
                          'para actualizar el cierre.',
                          style: tt.bodySmall?.copyWith(
                            color: cs.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FilaTotal extends StatelessWidget {
  const _FilaTotal({
    required this.label,
    required this.valor,
    this.destacado = false,
  });

  final String label;
  final String valor;
  final bool destacado;

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;
    final cs = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: (destacado ? tt.titleSmall : tt.bodyMedium)?.copyWith(
                fontWeight: destacado ? FontWeight.bold : FontWeight.normal,
                color: destacado ? cs.onSurface : cs.onSurfaceVariant,
              ),
            ),
          ),
          Text(
            valor,
            style: (destacado ? tt.titleMedium : tt.bodyMedium)?.copyWith(
              fontWeight: destacado ? FontWeight.bold : FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

// ═════════════════════════════════════════════════════════════════════════════
// Parsers compartidos
// ═════════════════════════════════════════════════════════════════════════════

int _parseCantidad(String texto) {
  final valor = int.tryParse(texto.trim()) ?? 0;
  return valor < 0 ? 0 : valor;
}

double _parseMonto(String texto) {
  final limpio = texto.trim().replaceAll(',', '.');
  if (limpio.isEmpty) return 0;
  final valor = double.tryParse(limpio) ?? 0;
  return valor < 0 ? 0 : valor;
}

String _textoMonto(double valor) {
  if (valor == 0) return '';
  if (valor == valor.roundToDouble()) return valor.toStringAsFixed(0);
  return valor.toStringAsFixed(2);
}

/// Escapa un campo para que pueda guardarse en un CSV.
String _csvCampo(Object? valor) {
  final texto = valor?.toString() ?? '';
  if (!texto.contains(RegExp(r'[",\r\n]'))) return texto;
  return '"${texto.replaceAll('"', '""')}"';
}

/// Número con punto decimal, sin separadores de miles, para el CSV.
String _csvNumero(double valor) => valor.toStringAsFixed(2);
