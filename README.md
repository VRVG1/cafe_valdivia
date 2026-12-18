# Cafe Valdivia

Aplicación Flutter local para la administración de una cafetería. Funciona en escritorio (Linux/Windows/macOS) y también puede compilarse para móvil, usando una base de datos SQLite local.

El sistema está pensado para **uso local y administrado por una sola persona (admin)**. No incluye roles de usuario ni autenticación.

## Estado actual

- **MVP operativo** para el negocio cafetero.
- Base de datos SQLite versionada: **esquema v22**.
- Suite de pruebas completa en verde: **402 tests**.
- Rama principal: `main`. El trabajo previo también está disponible en `master` y en las ramas `feat/*` y `fix/*`.

## Funcionalidades implementadas

- **Operación base**: ventas, compras, clientes, proveedores, artículos/insumos, productos, recetas y órdenes de producción.
- **Ventas con abonos**: registro de pagos parciales y control de saldo pendiente.
- **Caja**: fondo inicial, conteo por denominaciones, cuentas digitales, movimientos de efectivo y cierres guardados/bloqueados por día.
  - Cierre contable con **esperado vs contado vs diferencia** y reporte PDF.
- **Recibos/comprobantes PDF**: comprobantes imprimibles y compartibles para ventas y compras.
- **Inventario**:
  - Stock mínimo configurable y alertas en el almacén.
  - Ajustes de inventario con historial (merma, consumo interno o conteo físico).
- **Utilidad real**:
  - Costo estimado por receta/insumos.
  - Costo unitario histórico guardado al vender, para no distorsionar reportes cuando cambia el costo.
  - Margen real por producto en estadísticas y reporte PDF.
  - Desglose diario del reporte mensual/semanal ordenado por fecha.
- **Precio de distribuidor**:
  - Los clientes pueden marcarse como **distribuidor**.
  - Los artículos tienen un campo `precio_distribuidor` editable.
  - Por defecto se calcula como `precio_venta - 20`, con mínimo de `0`.
  - Al elegir un cliente distribuidor en una venta, el precio se precarga automáticamente; el usuario puede ajustarlo manualmente.
- **Estadísticas**: resumen semanal/mensual/anual/histórico, gráfica de ventas y compras, rankings de productos/clientes y utilidad.
- **Respaldo de base de datos**: exportación e importación con validación de integridad, verificación de esquema y restauración automática si la importación falla.
- **UI adaptable**: navegación y layout adaptados para teléfono, tableta y escritorio.
- **Pruebas**: cobertura de modelos, repositorios, servicios, widgets e integración.

## Estructura general

- `lib/Pages/`: pantallas por módulo (Ventas, Compras, Caja, Clientes, etc.).
- `lib/core/`: modelos, utilidades, tema y layout.
- `lib/providers/`: estado y lógica de negocio con Riverpod.
- `lib/repositorys/`: acceso a datos y consultas agregadas.
- `lib/services/`: base de datos y respaldo.
- `lib/Components/`: widgets reutilizables.
- `test/`: pruebas unitarias, de widgets e integración.

## Requisitos

- Flutter SDK (canal estable) compatible con Dart `^3.8.0`.
- Para escritorio: soporte habilitado en Flutter (`flutter config --enable-linux-desktop`, etc.).

## Ejecución

```bash
flutter pub get
flutter run
```

Para ejecutar en una plataforma específica:

```bash
flutter run -d linux
flutter run -d windows
flutter run -d chrome
```

## Pruebas

```bash
flutter test
dart analyze
```

## Respaldo de base de datos

Desde **Opciones > Respaldo de Base de datos** se puede:

- **Exportar** una copia de la base actual.
- **Importar** una copia previamente exportada.

La importación valida que el archivo sea una base SQLite íntegra de la app, comprueba la versión del esquema y crea un respaldo temporal del archivo original antes de reemplazarlo. Si algo falla, se restaura la base anterior.

## Pendientes y mejoras recomendadas

### Pendiente puntual

- Hacer nullable `DetalleCompra.idCompra` donde corresponda (`lib/Pages/Compras/agregar_compra_page.dart`). Es el último TODO de compras sin resolver.

### Robustez / calidad

- **Lotes y caducidad**: no implementados en la cafetería; se dejaron para el fork de abarrotes.
- **Impuestos/IVA**: no están modelados en compras ni ventas.
- **Respaldo automático**: recordatorio o copia programada local, además del export/import manual.
- **Auditoría**: bitácora de quién/cuándo editó, eliminó o cerró caja.
- **Documentación operativa**: ampliar este README con flujo de uso recomendado y capturas.

### Nice to have

- Código de barras/escáner para cobrar más rápido.
- Descuentos y promociones en ventas.
- Estado de cuenta más visible para clientes con saldo pendiente.
- Exportar reportes a CSV/Excel.
- Sincronización/nube multi-dispositivo (aumenta bastante la complejidad; no prioritario si el uso es local).
- Atajos de teclado para punto de venta en escritorio.

## Relación con el fork de abarrotes

Existe un fork (`abarrotes_valdivia`) creado desde este proyecto para una tienda de abarrotes. Las mejoras específicas de café **no se mezclan automáticamente de vuelta**: si se corrige un bug general aquí, se puede traer al fork con `git cherry-pick` desde el remote `cafe`.
