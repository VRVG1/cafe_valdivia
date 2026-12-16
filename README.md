# Cafe Valdivia

Aplicación Flutter local para la administración de una cafetería. Funciona en escritorio (Linux/Windows/macOS) y también puede compilarse para móvil, usando una base de datos SQLite local.

## Funcionalidades actuales

- **Operación base**: ventas, compras, clientes, proveedores, artículos/insumos, productos, recetas y órdenes de producción.
- **Ventas con abonos**: registro de pagos parciales y control de saldo pendiente.
- **Caja**: fondo inicial, conteo por denominaciones, cuentas digitales, movimientos de efectivo y cierres guardados/bloqueados por día.
- **Estadísticas**: resumen semanal/mensual/anual/histórico, gráfica de ventas y compras, y rankings de productos/clientes.
- **Respaldo de base de datos**: exportación e importación con validación de integridad, verificación de esquema y restauración automática si la importación falla.
- **Migraciones de esquema**: base de datos versionada (actualmente v17) con migraciones incrementales.
- **UI adaptable**: navegación adaptada para teléfono, tableta y escritorio.
- **Pruebas**: cobertura de modelos, repositorios, servicios, widgets e integración.

## Estructura general

- `lib/Pages/`: pantallas por módulo (Ventas, Compras, Caja, Clientes, etc.).
- `lib/core/`: modelos, utilidades, tema y layout.
- `lib/providers/`: estado y lógica de negocio con Riverpod.
- `lib/services/`: acceso a base de datos y respaldo.
- `lib/Components/`: widgets reutilizables.
- `test/`: pruebas unitarias, de widgets e integración.

## Requisitos

- Flutter SDK (canal estable) compatible con Dart `^3.8.0`.
- Para escritorio: soporte de escritorio habilitado en Flutter (`flutter config --enable-linux-desktop`, etc.).

## Ejecución

```bash
flutter pub get
flutter run
```

Para ejecutar en un dispositivo/plataforma específica:

```bash
flutter run -d linux
flutter run -d windows
flutter run -d chrome
```

## Pruebas

```bash
flutter test
```

## Respaldo de base de datos

Desde la sección **Opciones > Respaldo de Base de datos** se puede:

- **Exportar** una copia de la base actual.
- **Importar** una copia previamente exportada.

La importación valida que el archivo sea una base SQLite íntegra de la app, comprueba la versión del esquema y crea un respaldo temporal del archivo original antes de reemplazarlo. Si algo falla, se restaura la base anterior.

## Mejoras recomendadas

Lista de mejoras sugeridas para evolucionar el sistema. El orden recomendado prioriza el valor en operación diaria.

### Prioridad alta (más valor)

1. **Cierre operativo de caja más "contable"**
   - Mostrar claramente **esperado vs contado vs diferencia** (y motivo de diferencia).
   - Asociar método de pago de ventas/abonos a caja (efectivo vs cuenta digital) para cuadrar automáticamente.
   - Reporte/imprimible del cierre del día.

2. **Recibos/comprobantes**
   - Generar ticket/recibo PDF para venta (y opcionalmente compra) para imprimir o compartir.
   - Útil en mostrador y para reducir errores.

3. **Control de inventario más fino**
   - Alertas de stock mínimo (aviso proactivo cuando un artículo baje del umbral).
   - Ajuste de inventario por merma, consumo interno o conteo físico (con historial).
   - Opcional: lotes/caducidad si se manejan perecederos.

4. **Reportes de utilidad más reales**
   - La ganancia actual se calcula de forma general como `ventas - compras` (útil, pero gruesa).
   - Agregar costo por receta/consumo de insumos para ver margen por producto y ganancia real.

5. **Seguridad/roles básicos (si lo usan varias personas)**
   - PIN/usuario simple y roles (cajero/admin).
   - Proteger acciones sensibles: eliminar BD, importar respaldo, ver utilidades.

### Prioridad media (robustez/calidad)

- **Completar TODOs existentes**:
  - `lib/Pages/Compras/detalle_compra_page.dart`: subtotal/envío/descuento/IVA.
  - `lib/providers/Compra/compra_notifier.dart`: implementar soft delete real (el esquema ya tiene columnas `activo/deleted_at`).
  - `lib/Pages/Compras/agregar_compra_page.dart` y modelo de detalle: permitir campos nulos donde corresponda.
  - `lib/Components/table_resume.dart` y `lib/Pages/Articulos/articulo_lista_page.dart`: ajustes menores de consistencia/UI.
- **Respaldo automático**: recordatorio o copia programada local (además del export/import manual actual).
- **Auditoría**: bitácora de quién/cuándo editó/eliminó/cerró caja (especialmente útil con varios usuarios).
- **Documentación operativa**: ampliar este README con flujo de uso recomendado y capturas.
- **Fallo conocido (reporte mensual/semanal PDF)**: el desglose por día no se lista correctamente porque `_obtenerDetalle()` (`lib/Pages/Home/estadisticas_page.dart`) agrupa por la clave `fecha`, pero `ventasPorDia()`/`comprasPorDia()` (`lib/repositorys/venta_repository.dart` y `lib/repositorys/compra_repository.dart`) no seleccionan la columna `fecha` desde `V_Ventas_Por_Dia`/`V_Compras_Por_Dia` (y además ordenan por `orden`/día de semana en lugar de fecha cronológica).

### Nice to have (solo si se necesitan)

- Código de barras/escáner para cobrar más rápido.
- Descuentos/promociones en ventas.
- Límite de crédito/estado de cuenta más visible para clientes.
- Exportar reportes a CSV/Excel.
- Sincronización/nube multi-dispositivo (aumenta bastante la complejidad; no prioritario si el uso es local).
- Atajos de teclado para punto de venta en escritorio.

## Orden de implementación sugerido

Si el objetivo es usarlo en una sola cafetería, el sistema ya es un MVP sólido. Para la siguiente iteración, se sugiere este orden:

1. Cuadrar caja con método de pago + diferencia (esperado/contado/diferencia).
2. Ticket/recibo PDF.
3. Alertas de stock mínimo.
4. Cerrar los TODOs de compras/soft-delete.
