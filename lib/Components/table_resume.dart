import 'package:flutter/material.dart';
import 'package:cafe_valdivia/core/theme/app_constants.dart';
import 'package:cafe_valdivia/core/theme/stock_nivel.dart';

/// Tabla resumida reutilizable.
///
/// Cada item acepta opcionalmente:
/// - `producto` (o la clave indicada por [labelKey]): texto principal.
/// - `cantidad` (o la clave indicada por [cantidadKey]): texto de la segunda columna.
/// - `nota`: texto secundario bajo el nombre del producto.
/// - `nivel`: [NivelStock] para pintar badge/icono/tinte de la fila.
///
/// Las columnas `precio` y `total` deben recibir el texto ya formateado,
/// por ejemplo con `moneda()` de `core/utils/format_currency.dart`.
Widget tableResume(
  ColorScheme cs,
  TextTheme tt,
  List<Map<String, dynamic>> items,
  List<String> headers, {
  String labelKey = 'producto',
  String cantidadKey = 'cantidad',
}) {
  return ClipRRect(
    borderRadius: AppRadius.mdCircular,
    child: Table(
      columnWidths: const {
        0: FlexColumnWidth(3.0),
        1: FlexColumnWidth(1.5),
        2: FlexColumnWidth(1.8),
        3: FlexColumnWidth(1.8),
      },
      children: [
        TableRow(
          decoration: BoxDecoration(color: cs.primary),
          children: headers
              .map(
                (h) => Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 11,
                  ),
                  child: Text(
                    h,
                    style: tt.bodyMedium?.copyWith(
                      color: cs.onPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: h == 'Precio' || h == 'Total'
                        ? TextAlign.right
                        : TextAlign.left,
                  ),
                ),
              )
              .toList(),
        ),
        ...items.asMap().entries.map((entry) {
          final i = entry.key;
          final item = entry.value;
          final isEven = i.isEven;

          final nivel = item['nivel'] as NivelStock?;
          final tinteFila = nivel?.colorFila(cs);
          final colorFila =
              tinteFila ?? (isEven ? cs.surface : cs.surfaceContainerLowest);

          return TableRow(
            decoration: BoxDecoration(
              color: colorFila,
              border: Border(
                bottom: BorderSide(
                  color: cs.outlineVariant.withValues(alpha: 0.5),
                  width: 0.5,
                ),
              ),
            ),
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                child: Row(
                  children: [
                    if (nivel?.icono(cs) != null) ...[
                      Icon(
                        nivel!.icono(cs),
                        size: 16,
                        color: nivel.colorIcono(cs),
                      ),
                      const SizedBox(width: 6),
                    ],
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${item[labelKey] ?? ''}',
                            style: tt.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w500,
                              color: nivel == NivelStock.sinStock
                                  ? cs.error
                                  : null,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                          if (item['nota'] != null)
                            Text(
                              item['nota'],
                              style: tt.labelSmall?.copyWith(
                                color: cs.onSurfaceVariant,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              //Cantidad
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      color: nivel?.colorBadge(cs) ?? cs.primaryContainer,
                      borderRadius: AppRadius.lgCircular,
                    ),
                    child: Text(
                      '${item[cantidadKey] ?? ''}',
                      style: tt.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color:
                            nivel?.colorTextoBadge(cs) ?? cs.onPrimaryContainer,
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                child: Text(
                  item['precio'].toString(),
                  style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
                  textAlign: TextAlign.right,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                child: Text(
                  item['total'].toString(),
                  style: tt.bodyMedium?.copyWith(color: cs.onSurfaceVariant),
                  textAlign: TextAlign.right,
                ),
              ),
            ],
          );
        }),
      ],
    ),
  );
}
