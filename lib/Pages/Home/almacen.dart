import 'package:cafe_valdivia/Components/carta_resume.dart';
import 'package:cafe_valdivia/Components/error_view.dart';
import 'package:cafe_valdivia/Components/loading_view.dart';
import 'package:cafe_valdivia/Components/table_resume.dart';
import 'package:cafe_valdivia/core/models/articulo.dart';
import 'package:cafe_valdivia/core/theme/app_constants.dart';
import 'package:cafe_valdivia/core/theme/stock_nivel.dart';
import 'package:cafe_valdivia/core/utils/format_currency.dart';
import 'package:cafe_valdivia/providers/Articulo/articulo_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Sección del Home que muestra una tabla con los artículos de café del
/// almacén y las alertas de stock de los insumos.
///
/// Las familias indicadas en [_familias] se clasifican por el porcentaje de su
/// stock máximo manual (100%). Además se agregan los insumos que no pertenecen
/// a una familia pero cuyo stock está en o por debajo de su mínimo configurado,
/// o que no tienen stock. En ambos casos el aviso visual es
/// (normal / poco stock / crítico / sin stock).
class Almacen extends ConsumerWidget {
  const Almacen({super.key});

  /// Familias que aparecen en la tabla, junto con el stock que representa su
  /// 100%.
  ///
  /// La coincidencia se hace por fragmento del nombre (sin distinguir
  /// mayúsculas), así que cada entrada cubre todas sus variedades. El orden
  /// importa: si un nombre coincide con dos familias, gana la primera.
  ///
  /// Para agregar otro grupo, agrega una entrada aquí.
  static const List<_FamiliaStock> _familias = [
    _FamiliaStock('Cordoba', 300),
    _FamiliaStock('Cafe cereza', 1),
    _FamiliaStock('Bolita', 200),
    _FamiliaStock('Cafe verde', 300),
    _FamiliaStock('pergamino', 1),
    _FamiliaStock('Bolsa Cuarto', 200),
    _FamiliaStock('Bolsa Medio', 100),
    _FamiliaStock('Bolsa Kilo', 50),
    _FamiliaStock('cafe molido', 10),
    _FamiliaStock('cafe tostado', 10),
  ];

  /// Umbral superior: por encima de este porcentaje el stock se ve normal.
  static const double _umbralNormal = 40;

  /// Umbral inferior: por debajo de este porcentaje el aviso es grave.
  static const double _umbralCritico = 20;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final asyncArticulos = ref.watch(articuloProviderProvider);

    return Padding(
      padding: AppPadding.hLg,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: seccionEtiqueta("Almacén", cs)),
              Text(
                "Artículos e insumos",
                style: tt.bodySmall?.copyWith(color: cs.onSurfaceVariant),
              ),
            ],
          ),
          const SizedBox(height: 12),
          asyncArticulos.when(
            data: (articulos) => _tabla(cs, tt, articulos),
            loading: () => const ShimmerTableResume(rowCount: 5),
            error: (err, stack) => ErrorView(
              message: "No se pudieron cargar los artículos",
              onRetry: () => ref.invalidate(articuloProviderProvider),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tabla(ColorScheme cs, TextTheme tt, List<Articulo> articulos) {
    final familias = <Articulo>[];
    final alertas = <Articulo>[];

    for (final articulo in articulos) {
      if (_familia(articulo.nombre) != null) {
        familias.add(articulo);
      } else if (_nivelDesdeMinimo(articulo).requiereAviso) {
        // Insumos sin familia configurada: se incluyen solo si alcanzaron su
        // mínimo o no tienen stock, para no llenar la tabla con artículos sanos.
        alertas.add(articulo);
      }
    }

    if (familias.isEmpty && alertas.isEmpty) {
      return ErrorView(message: "No hay artículos en el almacén.");
    }

    // El 100% de cada familia es el stock máximo configurado manualmente.
    double porcentajeDe(Articulo articulo) {
      final familia = _familia(articulo.nombre);
      if (familia == null || familia.stockMaximo <= 0) return 0;
      return (articulo.stock / familia.stockMaximo * 100)
          .clamp(0, 100)
          .toDouble();
    }

    final porcentajes = <String, double>{
      for (final articulo in familias) articulo.nombre: porcentajeDe(articulo),
    };

    // ============ ORDEN DE LOS ARTÍCULOS ============
    // Cambia aquí el criterio de ordenamiento de la tabla.
    // 1. Los artículos sin stock van primero, después los críticos y los que
    //    tienen poco stock.
    // 2. Dentro de cada nivel, primero las alertas por mínimo y luego las
    //    familias, ordenadas por porcentaje ascendente y nombre.
    alertas.sort((a, b) => a.nombre.compareTo(b.nombre));
    familias.sort((a, b) {
      final pa = porcentajes[a.nombre]!;
      final pb = porcentajes[b.nombre]!;
      if (pa != pb) return pa.compareTo(pb);
      return a.nombre.compareTo(b.nombre);
    });

    final items = <Map<String, dynamic>>[
      for (final a in alertas) _filaAlerta(a),
      for (final a in familias)
        _filaFamilia(
          a,
          porcentajes[a.nombre]!,
          _nivel(a.stock, porcentajes[a.nombre]!),
        ),
    ];

    // Orden estable por nivel de aviso: conserva el orden anterior dentro de
    // cada grupo (familias por porcentaje, alertas por nombre).
    final ordenadas = items.asMap().entries.toList()
      ..sort((a, b) {
        final pa = _prioridad(a.value['nivel'] as NivelStock);
        final pb = _prioridad(b.value['nivel'] as NivelStock);
        if (pa != pb) return pa.compareTo(pb);
        return a.key.compareTo(b.key);
      });

    return tableResume(cs, tt, ordenadas.map((e) => e.value).toList(), [
      "Artículo",
      "Stock",
      "Costo",
      "Total",
    ]);
  }

  /// Fila de una familia: el aviso se calcula contra su máximo manual.
  Map<String, dynamic> _filaFamilia(
    Articulo articulo,
    double porcentaje,
    NivelStock nivel,
  ) {
    return <String, dynamic>{
      'producto': articulo.nombre,
      'nota': '${porcentaje.round()}% · ${nivel.etiqueta}',
      'nivel': nivel,
      'cantidad': _numero(articulo.stock),
      'precio': moneda(articulo.costoUnitario),
      'total': moneda(articulo.stock * articulo.costoUnitario),
    };
  }

  /// Fila de un insumo con alerta por su stock mínimo configurado.
  Map<String, dynamic> _filaAlerta(Articulo articulo) {
    final nivel = _nivelDesdeMinimo(articulo);
    return <String, dynamic>{
      'producto': articulo.nombre,
      'nota': 'Mín ${_numero(articulo.stockMinimo)} · ${nivel.etiqueta}',
      'nivel': nivel,
      'cantidad': _numero(articulo.stock),
      'precio': moneda(articulo.costoUnitario),
      'total': moneda(articulo.stock * articulo.costoUnitario),
    };
  }

  /// Prioridad de ordenamiento de los avisos (los más graves primero).
  int _prioridad(NivelStock nivel) {
    switch (nivel) {
      case NivelStock.sinStock:
        return 0;
      case NivelStock.critico:
        return 1;
      case NivelStock.advertencia:
        return 2;
      case NivelStock.normal:
        return 3;
    }
  }

  /// Aviso según el stock mínimo configurado para el insumo.
  NivelStock _nivelDesdeMinimo(Articulo articulo) =>
      NivelStock.desdeMinimo(articulo.stock, articulo.stockMinimo);

  /// Clasifica el artículo según su porcentaje de stock contra el máximo
  /// manual de su familia.
  NivelStock _nivel(double stock, double porcentaje) {
    if (stock <= 0) return NivelStock.sinStock;
    if (porcentaje < _umbralCritico) return NivelStock.critico;
    if (porcentaje < _umbralNormal) return NivelStock.advertencia;
    return NivelStock.normal;
  }

  /// Devuelve la familia a la que pertenece el artículo, o null si no coincide
  /// con ninguna de [_familias].
  static _FamiliaStock? _familia(String nombre) {
    for (final familia in _familias) {
      if (familia.coincide(nombre)) return familia;
    }
    return null;
  }
}

/// Familia de artículos que se muestra en la tabla del almacén.
class _FamiliaStock {
  /// Fragmento que debe contener el nombre del artículo. La comparación no
  /// distingue mayúsculas.
  final String nombre;

  /// Stock que representa el 100% de la familia.
  final double stockMaximo;

  const _FamiliaStock(this.nombre, this.stockMaximo);

  /// True si el nombre del artículo pertenece a esta familia.
  bool coincide(String nombreArticulo) =>
      nombreArticulo.toLowerCase() == nombre.toLowerCase();
}

String _numero(double valor) {
  if (valor == valor.roundToDouble()) return valor.toInt().toString();
  return valor.toStringAsFixed(2);
}
