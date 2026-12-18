import 'dart:io';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  /// Versión actual del esquema. Se usa también al validar/importar copias.
  static const int schemaVersion = 22;

  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static Database? _database;

  factory DatabaseHelper() => _instance;

  DatabaseHelper._internal();

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  static Future<String> resolveDatabasePath() async {
    if (Platform.isAndroid || Platform.isIOS) {
      return join(await getDatabasesPath(), "cafe_sales.db");
    }
    return join(Directory.current.path, "cafe_sales.db");
  }

  Future<Database> _initDatabase() async {
    final path = await resolveDatabasePath();

    return await openDatabase(
      path,
      version: schemaVersion,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
      onConfigure: _onConfigure,
    );
  }

  // Metodos para facilitar las pruebas
  Future<void> testOnCreate(Database db, [int version = schemaVersion]) =>
      _onCreate(db, version);

  Future<void> testOnUpgrade(Database db, int oldVersion, int newVersion) =>
      _onUpgrade(db, oldVersion, newVersion);

  Future<void> testOnConfigure(Database db) => _onConfigure(db);
  void setMockDatabase(Database database) {
    _database = database;
  }

  Future<void> closeAndReset() async {
    if (_database != null) {
      await _database!.close();
      _database = null;
    }
  }

  Future<void> _onConfigure(Database db) async {
    // Configura la base de datos para permitir el uso de transacciones
    await db.execute('PRAGMA foreign_keys = ON');
  }

  Future<void> _onUpgrade(Database db, int oldversion, int newVersion) async {
    // v19 se agrega antes de cualquier migración que recree vistas: desde v7
    // esas vistas ya consultan `stock_minimo`.
    if (newVersion >= 19) {
      await _agregarColumnaSiFalta(
        db,
        'Articulo',
        'stock_minimo',
        'REAL NOT NULL DEFAULT 0',
      );
    }

    // v21 se agrega antes de cualquier migración que recree vistas: la vista
    // de rentabilidad ya consulta `costo_unitario_venta` desde esta versión.
    if (newVersion >= 21) {
      await _agregarColumnaSiFalta(
        db,
        'Detalle_Venta',
        'costo_unitario_venta',
        'REAL DEFAULT NULL',
      );
    }

    // v22 se agrega antes de recrear vistas: `v_articulos_completos` y
    // `v_clientes_kilos` exponen los nuevos campos desde esta versión.
    if (newVersion >= 22) {
      await _agregarColumnaSiFalta(
        db,
        'Articulo',
        'precio_distribuidor',
        'REAL NOT NULL DEFAULT 0',
      );
      await _agregarColumnaSiFalta(
        db,
        'Cliente',
        'es_distribuidor',
        'INTEGER NOT NULL DEFAULT 0',
      );
    }

    if (oldversion < 6 && newVersion >= 6) {
      final tablas = [
        'Unidad_Medida',
        'Cliente',
        'Proveedor',
        'Articulo',
        'Compra',
        'Detalle_Compra',
        'Venta',
        'Detalle_Venta',
        'Receta',
        'Receta_Detalle',
        'Orden_Produccion',
        'Orden_Produccion_Consumo',
      ];
      for (final tabla in tablas) {
        await db.execute(
          "ALTER TABLE $tabla ADD COLUMN activo INTEGER DEFAULT 1",
        );
        await db.execute(
          "ALTER TABLE $tabla ADD COLUMN deleted_at TIMESTAMP DEFAULT NULL",
        );
        await db.execute(
          "ALTER TABLE $tabla ADD COLUMN updated_at TIMESTAMP DEFAULT NULL",
        );
      }
    }

    if (oldversion < 7 && newVersion >= 7) {
      await _recreateViews(db);
    }

    if (oldversion < 8 && newVersion >= 8) {
      await _createDeleteProtectionTriggers(db);
    }

    if (oldversion < 9 && newVersion >= 9) {
      await _recreateViews(db);
    }

    if (oldversion < 10 && newVersion >= 10) {
      await _recreateViews(db);
    }

    if (oldversion < 11 && newVersion >= 11) {
      await _recreateViews(db);
    }

    if (oldversion < 12 && newVersion >= 12) {
      await _recreateViews(db);
    }

    // La etiqueta del mes ahora se genera en Dart (core/utils/meses.dart).
    if (oldversion < 13 && newVersion >= 13) {
      await _recreateViews(db);
    }

    // Abonos parciales de ventas: tabla nueva, vista de saldos y backfill de
    // las ventas que ya estaban marcadas como pagadas.
    if (oldversion < 14 && newVersion >= 14) {
      await _createAbonoVentaTable(db);
      await _recreateViews(db);
      await _backfillAbonosVenta(db);
    }

    // El saldo de la venta se expone en la vista detallada para poder filtrar
    // y pintar las ventas pendientes en la lista.
    if (oldversion < 15 && newVersion >= 15) {
      await _recreateViews(db);
    }

    // Caja: conteo de efectivo por denominación, cuentas digitales y cierres
    // guardados por día.
    if (oldversion < 16 && newVersion >= 16) {
      await _createCajaTables(db);
    }

    // Caja: fondo inicial, bloqueo de cierres y movimientos de efectivo.
    if (oldversion < 17 && newVersion >= 17) {
      await _actualizarCajaV17(db);
    }

    // Caja contable: motivo de diferencia y método de pago en abonos/ventas.
    if (oldversion < 18 && newVersion >= 18) {
      await _actualizarCajaV18(db);
    }

    // Inventario: umbral de stock mínimo configurable por artículo.
    if (oldversion < 19 && newVersion >= 19) {
      await _actualizarInventarioV19(db);
    }

    // Inventario: historial de ajustes manuales (merma/consumo/conteo).
    if (oldversion < 20 && newVersion >= 20) {
      await _actualizarInventarioV20(db);
    }

    // Utilidad: la rentabilidad usa el costo guardado al vender, con fallback
    // al costo actual para las ventas anteriores a esta migración.
    if (oldversion < 21 && newVersion >= 21) {
      await _recreateViews(db);
    }

    // Distribuidores: precio especial por artículo y marca en el cliente.
    if (oldversion < 22 && newVersion >= 22) {
      await _backfillPreciosDistribuidor(db);
      await _recreateViews(db);
    }
  }

  /// Inicializa el precio de distribuidor de los artículos existentes con la
  /// regla por defecto (20 pesos menos que el precio de venta, mínimo 0).
  Future<void> _backfillPreciosDistribuidor(Database db) async {
    await db.execute('''
      UPDATE Articulo
      SET precio_distribuidor = MAX(0, precio_venta - 20)
      WHERE precio_distribuidor IS NULL OR precio_distribuidor = 0
    ''');
  }

  /// Agrega los campos y la tabla incorporados en la versión 17 de la caja.
  ///
  /// Se comprueba cada columna porque una base anterior a la versión 16 pudo
  /// crear la tabla ya con el esquema nuevo al ejecutar [_createCajaTables].
  Future<void> _actualizarCajaV17(Database db) async {
    await _agregarColumnaSiFalta(
      db,
      'Caja',
      'fondo_inicial',
      'REAL NOT NULL DEFAULT 0',
    );
    await _agregarColumnaSiFalta(
      db,
      'Caja',
      'bloqueada',
      'INTEGER NOT NULL DEFAULT 0',
    );
    await _createCajaMovimientoTable(db);

    // Los cierres que ya existían se consideran guardados y bloqueados.
    await db.execute('UPDATE Caja SET bloqueada = 1 WHERE activo = 1');
  }

  /// Agrega campos para cuadrar caja por método de pago y justificar diferencias.
  Future<void> _actualizarCajaV18(Database db) async {
    await _agregarColumnaSiFalta(db, 'Caja', 'motivo_diferencia', 'TEXT');
    await _agregarColumnaSiFalta(
      db,
      'Abono_Venta',
      'metodo_pago',
      "TEXT NOT NULL DEFAULT 'efectivo'",
    );
    await _agregarColumnaSiFalta(
      db,
      'Abono_Venta',
      'id_cuenta',
      'INTEGER REFERENCES Cuenta_Digital(id_cuenta)',
    );
    await _agregarColumnaSiFalta(
      db,
      'Venta',
      'metodo_pago',
      "TEXT NOT NULL DEFAULT 'efectivo'",
    );
    await _agregarColumnaSiFalta(
      db,
      'Venta',
      'id_cuenta',
      'INTEGER REFERENCES Cuenta_Digital(id_cuenta)',
    );
  }

  /// Agrega el umbral de stock mínimo y actualiza las vistas de inventario para
  /// que el estado del stock use el valor configurado por artículo en lugar
  /// del umbral fijo anterior.
  Future<void> _actualizarInventarioV19(Database db) async {
    await _agregarColumnaSiFalta(
      db,
      'Articulo',
      'stock_minimo',
      'REAL NOT NULL DEFAULT 0',
    );
    await _createArticulosCompletosView(db);
    await _createInventarioStockView(db);
  }

  /// Crea la tabla de ajustes manuales de inventario.
  ///
  /// Se usa tanto al crear una base nueva como en la migración v20.
  Future<void> _createAjusteInventarioTable(Database db) async {
    await db.execute('''
  CREATE TABLE IF NOT EXISTS Ajuste_Inventario (
    id_ajuste INTEGER PRIMARY KEY AUTOINCREMENT,
    id_articulo INTEGER NOT NULL,
    tipo TEXT NOT NULL CHECK(tipo IN ('MERMA', 'CONSUMO_INTERNO', 'CONTEO_FISICO')),
    cantidad REAL NOT NULL,
    stock_anterior REAL NOT NULL,
    stock_nuevo REAL NOT NULL,
    nota TEXT,
    fecha DATETIME NOT NULL,
    activo INTEGER DEFAULT 1,
    deleted_at TIMESTAMP DEFAULT NULL,
    updated_at TIMESTAMP DEFAULT NULL,
    FOREIGN KEY (id_articulo) REFERENCES Articulo (id_articulo)
      ON DELETE RESTRICT ON UPDATE CASCADE
  )
''');
    await db.execute(
      'CREATE INDEX IF NOT EXISTS idx_ajuste_articulo ON Ajuste_Inventario(id_articulo)',
    );
  }

  Future<void> _actualizarInventarioV20(Database db) async {
    await _createAjusteInventarioTable(db);
  }

  Future<void> _agregarColumnaSiFalta(
    Database db,
    String tabla,
    String columna,
    String definicion,
  ) async {
    final columnas = await db.rawQuery('PRAGMA table_info($tabla)');
    final existe = columnas.any((fila) => fila['name'] == columna);
    if (!existe) {
      await db.execute('ALTER TABLE $tabla ADD COLUMN $columna $definicion');
    }
  }

  Future<void> _createAbonoVentaTable(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS Abono_Venta (
        id_abono INTEGER PRIMARY KEY AUTOINCREMENT,
        id_venta INTEGER NOT NULL,
        monto REAL NOT NULL CHECK(monto > 0),
        fecha DATETIME NOT NULL,
        nota TEXT,
        metodo_pago TEXT NOT NULL DEFAULT 'efectivo',
        id_cuenta INTEGER,
        activo INTEGER DEFAULT 1,
        deleted_at TIMESTAMP DEFAULT NULL,
        updated_at TIMESTAMP DEFAULT NULL,
        FOREIGN KEY (id_venta) REFERENCES Venta (id_venta) ON DELETE RESTRICT,
        FOREIGN KEY (id_cuenta) REFERENCES Cuenta_Digital (id_cuenta) ON DELETE SET NULL
      )
    ''');
    await db.execute(
      'CREATE INDEX IF NOT EXISTS idx_abono_venta ON Abono_Venta(id_venta, fecha)',
    );
  }

  /// Tablas del módulo de caja.
  ///
  /// - `Cuenta_Digital`: catálogo de bancos, tarjetas y billeteras.
  /// - `Caja`: cierre guardado de un día (un registro por fecha).
  /// - `Caja_Denominacion`: conteo de billetes y monedas del cierre.
  /// - `Caja_Cuenta`: saldo que tenía cada cuenta digital al cerrar.
  ///
  /// Los saldos de las cuentas se guardan por cierre para que editar el saldo
  /// actual de una cuenta no altere los cierres históricos.
  Future<void> _createCajaTables(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS Cuenta_Digital (
        id_cuenta INTEGER PRIMARY KEY AUTOINCREMENT,
        nombre TEXT NOT NULL CHECK(nombre != ''),
        tipo TEXT NOT NULL DEFAULT 'banco'
          CHECK(tipo IN ('banco', 'tarjeta', 'billetera', 'otro')),
        activo INTEGER DEFAULT 1,
        deleted_at TIMESTAMP DEFAULT NULL,
        updated_at TIMESTAMP DEFAULT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS Caja (
        id_caja INTEGER PRIMARY KEY AUTOINCREMENT,
        fecha TEXT NOT NULL UNIQUE,
        total_ventas REAL NOT NULL DEFAULT 0,
        total_abonos REAL NOT NULL DEFAULT 0,
        total_efectivo REAL NOT NULL DEFAULT 0,
        total_digital REAL NOT NULL DEFAULT 0,
        diferencia REAL NOT NULL DEFAULT 0,
        fondo_inicial REAL NOT NULL DEFAULT 0,
        base_validacion TEXT NOT NULL DEFAULT 'ventas'
          CHECK(base_validacion IN ('ventas', 'cobros')),
        bloqueada INTEGER NOT NULL DEFAULT 0,
        notas TEXT,
        motivo_diferencia TEXT,
        activo INTEGER DEFAULT 1,
        deleted_at TIMESTAMP DEFAULT NULL,
        updated_at TIMESTAMP DEFAULT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS Caja_Denominacion (
        id_caja_denominacion INTEGER PRIMARY KEY AUTOINCREMENT,
        id_caja INTEGER NOT NULL,
        denominacion INTEGER NOT NULL,
        cantidad INTEGER NOT NULL DEFAULT 0 CHECK(cantidad >= 0),
        activo INTEGER DEFAULT 1,
        deleted_at TIMESTAMP DEFAULT NULL,
        updated_at TIMESTAMP DEFAULT NULL,
        FOREIGN KEY (id_caja) REFERENCES Caja (id_caja) ON DELETE CASCADE,
        UNIQUE(id_caja, denominacion)
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS Caja_Cuenta (
        id_caja_cuenta INTEGER PRIMARY KEY AUTOINCREMENT,
        id_caja INTEGER NOT NULL,
        id_cuenta INTEGER NOT NULL,
        saldo REAL NOT NULL DEFAULT 0,
        activo INTEGER DEFAULT 1,
        deleted_at TIMESTAMP DEFAULT NULL,
        updated_at TIMESTAMP DEFAULT NULL,
        FOREIGN KEY (id_caja) REFERENCES Caja (id_caja) ON DELETE CASCADE,
        FOREIGN KEY (id_cuenta) REFERENCES Cuenta_Digital (id_cuenta)
          ON DELETE RESTRICT,
        UNIQUE(id_caja, id_cuenta)
      )
    ''');

    await db.execute(
      'CREATE INDEX IF NOT EXISTS idx_caja_fecha ON Caja(fecha)',
    );
    await db.execute(
      'CREATE INDEX IF NOT EXISTS idx_caja_denominacion_caja '
      'ON Caja_Denominacion(id_caja)',
    );
    await db.execute(
      'CREATE INDEX IF NOT EXISTS idx_caja_cuenta_caja ON Caja_Cuenta(id_caja)',
    );
    await _createCajaMovimientoTable(db);
  }

  /// Movimientos de efectivo (ingresos, retiros y gastos) de un cierre.
  Future<void> _createCajaMovimientoTable(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS Caja_Movimiento (
        id_movimiento INTEGER PRIMARY KEY AUTOINCREMENT,
        id_caja INTEGER NOT NULL,
        tipo TEXT NOT NULL
          CHECK(tipo IN ('ingreso', 'retiro', 'gasto')),
        monto REAL NOT NULL CHECK(monto > 0),
        nota TEXT,
        activo INTEGER DEFAULT 1,
        deleted_at TIMESTAMP DEFAULT NULL,
        updated_at TIMESTAMP DEFAULT NULL,
        FOREIGN KEY (id_caja) REFERENCES Caja (id_caja) ON DELETE CASCADE
      )
    ''');
    await db.execute(
      'CREATE INDEX IF NOT EXISTS idx_caja_movimiento_caja '
      'ON Caja_Movimiento(id_caja)',
    );
  }

  /// Las ventas pagadas antes de existir los abonos reciben un abono único por
  /// su total. Así el campo `pagado` sigue siendo derivado de los abonos.
  Future<void> _backfillAbonosVenta(Database db) async {
    await db.execute('''
      INSERT INTO Abono_Venta (id_venta, monto, fecha, nota, activo, updated_at)
      SELECT
        vr.id_venta,
        IFNULL(vr.total_venta, 0) AS monto,
        vr.fecha,
        'Abono migrado',
        1,
        datetime('now')
      FROM v_ventas_resumen vr
      JOIN Venta v ON v.id_venta = vr.id_venta
      WHERE v.pagado = 1
        AND v.estado != 'cancelado'
        AND IFNULL(vr.total_venta, 0) > 0
        AND NOT EXISTS (
          SELECT 1 FROM Abono_Venta a
          WHERE a.id_venta = vr.id_venta AND a.activo = 1
        )
    ''');
  }

  Future<void> _recreateViews(Database db) async {
    await db.execute('DROP VIEW IF EXISTS v_articulos_completos');
    await db.execute('DROP VIEW IF EXISTS v_compras_resumen');
    await db.execute('DROP VIEW IF EXISTS v_ventas_resumen');
    await db.execute('DROP VIEW IF EXISTS v_recetas_detalle');
    await db.execute('DROP VIEW IF EXISTS v_produccion_resumen');
    await db.execute('DROP VIEW IF EXISTS v_rentabilidad_ventas');
    await db.execute('DROP VIEW IF EXISTS v_inventario_stock');
    await db.execute('DROP VIEW IF EXISTS v_consumo_insumos_periodo');
    await db.execute('DROP VIEW IF EXISTS v_compras_list');
    await db.execute('DROP VIEW IF EXISTS V_Venta_Detallada');
    await db.execute('DROP VIEW IF EXISTS V_Compra_Detallada');
    await db.execute('DROP VIEW IF EXISTS v_clientes_kilos');
    await db.execute('DROP VIEW IF EXISTS V_Ventas_Por_Dia');
    await db.execute('DROP VIEW IF EXISTS V_Compras_Por_Dia');
    await db.execute('DROP VIEW IF EXISTS V_Movimiento_Mensual');
    await db.execute('DROP VIEW IF EXISTS v_ventas_saldo');

    await _createViews(db);
  }

  /// Vista de artículos con su umbral de stock mínimo.
  ///
  /// Se separa del resto de vistas para poder actualizarla en la migración v19
  /// sin depender de que existan todas las demás tablas.
  Future<void> _createArticulosCompletosView(Database db) async {
    await db.execute('DROP VIEW IF EXISTS v_articulos_completos');
    await db.execute('''
  CREATE VIEW v_articulos_completos AS
  SELECT
    a.id_articulo,
    a.nombre AS articulo,
    a.descripcion,
    a.tipo,
    a.costo_unitario,
    a.precio_venta,
    a.precio_distribuidor,
    a.stock,
    a.stock_minimo,
    um.nombre AS unidad_medida
  FROM Articulo a
  JOIN Unidad_Medida um ON a.id_unidad = um.id_unidad
  WHERE a.activo = 1 AND um.activo = 1;
''');
  }

  /// Vista de inventario: el estado `BAJO` usa el mínimo de cada artículo.
  Future<void> _createInventarioStockView(Database db) async {
    await db.execute('DROP VIEW IF EXISTS v_inventario_stock');
    await db.execute('''
  CREATE VIEW v_inventario_stock AS
  SELECT
    a.id_articulo,
    a.nombre,
    a.descripcion,
    a.tipo,
    a.stock,
    a.stock_minimo,
    um.nombre AS unidad,
    a.costo_unitario,
    (a.stock * a.costo_unitario) AS valor_inventario,
    CASE
      WHEN a.stock <= 0 THEN 'SIN STOCK'
      WHEN a.stock_minimo > 0 AND a.stock <= a.stock_minimo THEN 'BAJO'
      ELSE 'OK'
    END AS estado_stock
  FROM Articulo a
  JOIN Unidad_Medida um ON a.id_unidad = um.id_unidad
  WHERE a.activo = 1 AND um.activo = 1
''');
  }

  Future<void> _createViews(Database db) async {
    await _createArticulosCompletosView(db);

    await db.execute('''
  CREATE VIEW IF NOT EXISTS v_compras_resumen AS
  SELECT 
    c.id_compra,
    c.fecha,
    c.detalles,
    c.pagado,
    p.nombre AS proveedor,
    p.telefono AS telefono_proveedor,
    COUNT(dc.id_detalle_compra) AS cantidad_items,
    SUM(dc.cantidad * dc.precio_unitario_compra) AS total_compra
  FROM Compra c
  JOIN Proveedor p ON c.id_proveedor = p.id_proveedor
  LEFT JOIN Detalle_Compra dc ON c.id_compra = dc.id_compra
  WHERE c.activo = 1 AND p.activo = 1
  GROUP BY c.id_compra
''');

    await db.execute('''
  CREATE VIEW IF NOT EXISTS v_ventas_resumen AS
  SELECT 
    v.id_venta,
    v.fecha,
    v.detalles,
    v.pagado,
    v.estado,
    cl.nombre || ' ' || cl.apellido AS cliente,
    cl.telefono AS telefono_cliente,
    cl.email AS email_cliente,
    COUNT(dv.id_detalle_venta) AS cantidad_items,
    SUM(dv.cantidad * dv.precio_unitario_venta) AS total_venta
  FROM Venta v
  JOIN Cliente cl ON v.id_cliente = cl.id_cliente
  LEFT JOIN Detalle_Venta dv ON v.id_venta = dv.id_venta
  WHERE v.activo = 1 AND cl.activo = 1
  GROUP BY v.id_venta
''');

    // Saldo de cada venta. Los abonos se agrupan antes del JOIN para no
    // duplicar el total cuando la venta tiene varios artículos.
    await db.execute('''
  CREATE VIEW IF NOT EXISTS v_ventas_saldo AS
  WITH totales AS (
    SELECT
      v.id_venta,
      v.fecha,
      v.id_cliente,
      v.pagado,
      IFNULL(SUM(dv.cantidad * dv.precio_unitario_venta), 0) AS total
    FROM Venta v
    LEFT JOIN Detalle_Venta dv
      ON dv.id_venta = v.id_venta AND dv.activo = 1
    WHERE v.activo = 1 AND v.estado != 'cancelado'
    GROUP BY v.id_venta
  ),
  abonos AS (
    SELECT
      id_venta,
      IFNULL(SUM(monto), 0) AS abonado,
      COUNT(*) AS num_abonos
    FROM Abono_Venta
    WHERE activo = 1
    GROUP BY id_venta
  )
  SELECT
    t.id_venta,
    t.fecha,
    t.id_cliente,
    t.total,
    IFNULL(a.abonado, 0) AS abonado,
    MAX(t.total - IFNULL(a.abonado, 0), 0) AS saldo,
    IFNULL(a.num_abonos, 0) AS num_abonos,
    CASE WHEN IFNULL(a.abonado, 0) >= t.total THEN 1 ELSE 0 END AS pagado_calculado
  FROM totales t
  LEFT JOIN abonos a ON a.id_venta = t.id_venta
''');

    await db.execute('''
  CREATE VIEW IF NOT EXISTS v_recetas_detalle AS
  SELECT 
    r.id_receta,
    r.nombre AS nombre_receta,
    r.cantidad_base,
    ap.nombre AS producto_final,
    ap.id_articulo AS id_producto_final,
    ac.nombre AS componente,
    ac.id_articulo AS id_componente,
    rd.cantidad AS cantidad_necesaria,
    um.nombre AS unidad_componente,
    ac.costo_unitario AS costo_unitario_actual,
    (rd.cantidad * ac.costo_unitario) AS costo_componente,
    (SELECT SUM(rd2.cantidad * a2.costo_unitario)
     FROM Receta_Detalle rd2
     JOIN Articulo a2 ON rd2.id_articulo_componente = a2.id_articulo
     WHERE rd2.id_receta = r.id_receta) AS costo_total_receta_estimado
  FROM Receta r
  JOIN Articulo ap ON r.id_articulo_producto = ap.id_articulo
  JOIN Receta_Detalle rd ON r.id_receta = rd.id_receta
  JOIN Articulo ac ON rd.id_articulo_componente = ac.id_articulo
  JOIN Unidad_Medida um ON rd.id_unidad = um.id_unidad
  WHERE r.activo = 1 AND ap.activo = 1 AND ac.activo = 1 AND um.activo = 1
''');

    await db.execute('''
  CREATE VIEW IF NOT EXISTS v_produccion_resumen AS
  SELECT 
    op.id_orden_produccion,
    op.fecha,
    op.cantidad_producida,
    op.costo_total_produccion,
    op.notas,
    r.nombre AS receta,
    ap.nombre AS producto_producido,
    COUNT(opc.id_consumo) AS cantidad_insumos_diferentes,
    SUM(opc.cantidad_usada) AS total_unidades_consumidas,
    SUM(opc.cantidad_usada * opc.costo_articulo_momento) AS costo_real_calculado
  FROM Orden_Produccion op
  JOIN Receta r ON op.id_receta = r.id_receta
  JOIN Articulo ap ON r.id_articulo_producto = ap.id_articulo
  LEFT JOIN Orden_Produccion_Consumo opc ON op.id_orden_produccion = opc.id_orden_produccion AND opc.activo = 1
  WHERE op.activo = 1 AND r.activo = 1 AND ap.activo = 1
  GROUP BY op.id_orden_produccion
''');

    await db.execute('''
  CREATE VIEW IF NOT EXISTS v_rentabilidad_ventas AS
  SELECT 
    v.id_venta,
    v.fecha,
    cl.nombre || ' ' || cl.apellido AS cliente,
    a.nombre AS articulo,
    dv.id_articulo,
    dv.cantidad,
    dv.precio_unitario_venta,
    a.costo_unitario AS costo_unitario_actual,
    COALESCE(dv.costo_unitario_venta, a.costo_unitario) AS costo_unitario,
    CASE WHEN dv.costo_unitario_venta IS NULL THEN 0 ELSE 1 END AS costo_historico,
    (dv.cantidad * dv.precio_unitario_venta) AS ingreso,
    (dv.cantidad * COALESCE(dv.costo_unitario_venta, a.costo_unitario)) AS costo_estimado,
    (dv.cantidad * dv.precio_unitario_venta) - (dv.cantidad * COALESCE(dv.costo_unitario_venta, a.costo_unitario)) AS ganancia_neta,
    CASE 
      WHEN (dv.cantidad * dv.precio_unitario_venta) > 0 
      THEN ROUND(((dv.cantidad * dv.precio_unitario_venta) - (dv.cantidad * COALESCE(dv.costo_unitario_venta, a.costo_unitario))) * 100.0 / (dv.cantidad * dv.precio_unitario_venta), 2)
      ELSE 0 
    END AS margen_porcentaje
  FROM Venta v
  JOIN Cliente cl ON v.id_cliente = cl.id_cliente
  JOIN Detalle_Venta dv ON v.id_venta = dv.id_venta
  JOIN Articulo a ON dv.id_articulo = a.id_articulo
  WHERE v.activo = 1 AND cl.activo = 1 AND dv.activo = 1 AND a.activo = 1
''');

    await _createInventarioStockView(db);

    await db.execute('''
  CREATE VIEW IF NOT EXISTS v_consumo_insumos_periodo AS
  SELECT 
    a.id_articulo,
    a.nombre AS insumo,
    um.nombre AS unidad,
    SUM(opc.cantidad_usada) AS total_consumido,
    SUM(opc.cantidad_usada * opc.costo_articulo_momento) AS costo_total_consumido,
    MIN(op.fecha) AS primera_fecha,
    MAX(op.fecha) AS ultima_fecha
  FROM Orden_Produccion_Consumo opc
  JOIN Orden_Produccion op ON opc.id_orden_produccion = op.id_orden_produccion
  JOIN Articulo a ON opc.id_articulo = a.id_articulo
  JOIN Unidad_Medida um ON a.id_unidad = um.id_unidad
  WHERE opc.activo = 1 AND op.activo = 1 AND a.activo = 1 AND um.activo = 1
  GROUP BY a.id_articulo
''');

    await db.execute('''
  CREATE VIEW IF NOT EXISTS v_compras_list AS 
    SELECT
      c.id_compra,
      c.fecha,
      c.pagado,
      p.id_proveedor,
      p.nombre AS nombre_proveedor,
      SUM(CAST(dc.cantidad AS REAL) * CAST(dc.precio_unitario_compra AS REAL)) AS total_compra
    FROM Compra AS c
    JOIN Proveedor AS p ON c.id_proveedor = p.id_proveedor
    JOIN Detalle_Compra as dc ON c.id_compra = dc.id_compra
    WHERE c.activo = 1 AND p.activo = 1 AND dc.activo = 1
    GROUP BY c.id_compra
    ORDER BY c.fecha ASC
''');

    await db.execute('''
  CREATE VIEW IF NOT EXISTS V_Venta_Detallada AS
  SELECT 
    v.id_venta,
    v.fecha,
    v.detalles AS detalles_venta,
    v.pagado,
    IFNULL(s.saldo, 0) AS saldo,
    v.id_cliente,
    cl.nombre AS nombre_cliente,
    cl.apellido AS apellido_cliente,
    dv.id_detalle_venta,
    dv.id_articulo,
    a.nombre AS nombre_articulo,
    dv.cantidad,
    dv.precio_unitario_venta,
    (dv.cantidad * dv.precio_unitario_venta) AS subtotal
  FROM Venta v
  JOIN Cliente cl ON v.id_cliente = cl.id_cliente
  JOIN Detalle_Venta dv ON v.id_venta = dv.id_venta
  JOIN Articulo a ON dv.id_articulo = a.id_articulo
  LEFT JOIN v_ventas_saldo s ON s.id_venta = v.id_venta
  WHERE v.activo = 1 AND cl.activo = 1 AND dv.activo = 1 AND a.activo = 1
''');

    await db.execute('''
  CREATE VIEW IF NOT EXISTS V_Compra_Detallada AS
  SELECT 
    c.id_compra,
    c.fecha,
    c.pagado,
    p.nombre AS nombre_proveedor,
    dc.id_detalle_compra,
    dc.id_articulo,
    a.nombre AS nombre_articulo,
    dc.cantidad,
    dc.precio_unitario_compra,
    (dc.cantidad * dc.precio_unitario_compra) AS subtotal
  FROM Compra c
  JOIN Proveedor p ON c.id_proveedor = p.id_proveedor
  JOIN Detalle_Compra dc ON c.id_compra = dc.id_compra
  JOIN Articulo a ON dc.id_articulo = a.id_articulo
  WHERE c.activo = 1 AND p.activo = 1 AND dc.activo = 1 AND a.activo = 1
''');

    await db.execute('''
CREATE VIEW IF NOT EXISTS v_clientes_kilos AS
SELECT 
  c.id_cliente,
  c.nombre,
  c.apellido,
  c.telefono,
  c.email,
  c.es_distribuidor,
  COALESCE(SUM(CASE WHEN um.nombre LIKE '%Kg%' OR um.nombre LIKE '%kilo%' THEN dv.cantidad END), 0) AS kilos,
  COALESCE(SUM(CASE WHEN um.nombre LIKE '%Kg%' OR um.nombre LIKE '%kilo%' THEN dv.cantidad * dv.precio_unitario_venta END), 0) AS total
FROM Cliente c
LEFT JOIN Venta v ON c.id_cliente = v.id_cliente
LEFT JOIN Detalle_Venta dv ON v.id_venta = dv.id_venta
LEFT JOIN Articulo a ON dv.id_articulo = a.id_articulo
LEFT JOIN Unidad_Medida um ON a.id_unidad = um.id_unidad
WHERE c.activo = 1
GROUP BY c.id_cliente
''');

    await db.execute('''
CREATE VIEW IF NOT EXISTS V_Ventas_Por_Dia AS
SELECT
  CASE strftime('%w', v.fecha)
    WHEN '0' THEN 'Domingo' WHEN '1' THEN 'Lunes' WHEN '2' THEN 'Martes'
    WHEN '3' THEN 'Miércoles' WHEN '4' THEN 'Jueves' WHEN '5' THEN 'Viernes'
    WHEN '6' THEN 'Sábado' END AS dia,
  CAST(strftime('%w', v.fecha) AS INTEGER) AS orden,
  date(v.fecha) AS fecha,
  COUNT(DISTINCT v.id_venta) AS num_ventas,
  IFNULL(SUM(v.cantidad), 0) AS total_cantidad,
  IFNULL(SUM(v.subtotal), 0) AS total_venta
FROM V_Venta_Detallada v
GROUP BY date(v.fecha);
''');

    await db.execute('''
CREATE VIEW IF NOT EXISTS V_Compras_Por_Dia AS
SELECT
  CASE strftime('%w', c.fecha)
    WHEN '0' THEN 'Domingo' WHEN '1' THEN 'Lunes' WHEN '2' THEN 'Martes'
    WHEN '3' THEN 'Miércoles' WHEN '4' THEN 'Jueves' WHEN '5' THEN 'Viernes'
    WHEN '6' THEN 'Sábado' END AS dia,
  CAST(strftime('%w', c.fecha) AS INTEGER) AS orden,
  date(c.fecha) AS fecha,
  COUNT(DISTINCT c.id_compra) AS num_compras,
  IFNULL(SUM(c.cantidad), 0) AS total_cantidad,
  IFNULL(SUM(c.subtotal), 0) AS total_compra
FROM V_Compra_Detallada c
GROUP BY date(c.fecha);
''');

    await db.execute('''
CREATE VIEW IF NOT EXISTS V_Movimiento_Mensual AS
WITH
  ventas AS (
    SELECT
      strftime('%Y-%m', fecha) AS periodo,
      COUNT(DISTINCT id_venta) AS num_ventas,
      SUM(subtotal) AS total_ventas
    FROM V_Venta_Detallada
    GROUP BY periodo
  ),
  compras AS (
    SELECT
      strftime('%Y-%m', fecha) AS periodo,
      COUNT(DISTINCT id_compra) AS num_compras,
      SUM(subtotal) AS total_compras
    FROM V_Compra_Detallada
    GROUP BY periodo
  ),
  periodos AS (
    SELECT periodo FROM ventas
    UNION
    SELECT periodo FROM compras
  )
SELECT
  p.periodo,
  CAST(substr(p.periodo, 1, 4) AS INTEGER) AS anio,
  CAST(substr(p.periodo, 6, 2) AS INTEGER) AS mes,
  IFNULL(v.num_ventas, 0) AS num_ventas,
  IFNULL(v.total_ventas, 0) AS total_ventas,
  IFNULL(c.num_compras, 0) AS num_compras,
  IFNULL(c.total_compras, 0) AS total_compras
FROM periodos p
LEFT JOIN ventas v ON v.periodo = p.periodo
LEFT JOIN compras c ON c.periodo = p.periodo;
''');
  }

  Future<void> _createDeleteProtectionTriggers(Database db) async {
    // --- Cliente ---
    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_cliente_before_update
  BEFORE UPDATE ON Cliente
  FOR EACH ROW
  BEGIN
    SELECT RAISE(ABORT, 'No se puede eliminar: tiene ventas activas asociadas')
    WHERE NEW.activo = 0 AND OLD.activo = 1
      AND EXISTS (SELECT 1 FROM Venta WHERE id_cliente = OLD.id_cliente AND activo = 1);
  END;
''');

    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_cliente_before_delete
  BEFORE DELETE ON Cliente
  FOR EACH ROW
  BEGIN
    SELECT RAISE(ABORT, 'No se puede eliminar: tiene ventas activas asociadas')
    WHERE EXISTS (SELECT 1 FROM Venta WHERE id_cliente = OLD.id_cliente AND activo = 1);
  END;
''');

    // --- Proveedor ---
    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_proveedor_before_update
  BEFORE UPDATE ON Proveedor
  FOR EACH ROW
  BEGIN
    SELECT RAISE(ABORT, 'No se puede eliminar: tiene compras activas asociadas')
    WHERE NEW.activo = 0 AND OLD.activo = 1
      AND EXISTS (SELECT 1 FROM Compra WHERE id_proveedor = OLD.id_proveedor AND activo = 1);
  END;
''');

    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_proveedor_before_delete
  BEFORE DELETE ON Proveedor
  FOR EACH ROW
  BEGIN
    SELECT RAISE(ABORT, 'No se puede eliminar: tiene compras activas asociadas')
    WHERE EXISTS (SELECT 1 FROM Compra WHERE id_proveedor = OLD.id_proveedor AND activo = 1);
  END;
''');

    // --- Articulo ---
    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_articulo_before_update
  BEFORE UPDATE ON Articulo
  FOR EACH ROW
  BEGIN
    SELECT RAISE(ABORT, 'No se puede eliminar: tiene registros asociados')
    WHERE NEW.activo = 0 AND OLD.activo = 1
      AND (
        EXISTS (SELECT 1 FROM Detalle_Venta WHERE id_articulo = OLD.id_articulo AND activo = 1)
        OR EXISTS (SELECT 1 FROM Detalle_Compra WHERE id_articulo = OLD.id_articulo AND activo = 1)
        OR EXISTS (SELECT 1 FROM Receta WHERE id_articulo_producto = OLD.id_articulo AND activo = 1)
        OR EXISTS (SELECT 1 FROM Receta_Detalle WHERE id_articulo_componente = OLD.id_articulo AND activo = 1)
        OR EXISTS (SELECT 1 FROM Orden_Produccion_Consumo WHERE id_articulo = OLD.id_articulo AND activo = 1)
      );
  END;
''');

    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_articulo_before_delete
  BEFORE DELETE ON Articulo
  FOR EACH ROW
  BEGIN
    SELECT RAISE(ABORT, 'No se puede eliminar: tiene registros asociados')
    WHERE EXISTS (SELECT 1 FROM Detalle_Venta WHERE id_articulo = OLD.id_articulo AND activo = 1)
      OR EXISTS (SELECT 1 FROM Detalle_Compra WHERE id_articulo = OLD.id_articulo AND activo = 1)
      OR EXISTS (SELECT 1 FROM Receta WHERE id_articulo_producto = OLD.id_articulo AND activo = 1)
      OR EXISTS (SELECT 1 FROM Receta_Detalle WHERE id_articulo_componente = OLD.id_articulo AND activo = 1)
      OR EXISTS (SELECT 1 FROM Orden_Produccion_Consumo WHERE id_articulo = OLD.id_articulo AND activo = 1);
  END;
''');

    // --- Unidad_Medida ---
    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_unidad_medida_before_update
  BEFORE UPDATE ON Unidad_Medida
  FOR EACH ROW
  BEGIN
    SELECT RAISE(ABORT, 'No se puede eliminar: tiene artículos o recetas que la usan')
    WHERE NEW.activo = 0 AND OLD.activo = 1
      AND (
        EXISTS (SELECT 1 FROM Articulo WHERE id_unidad = OLD.id_unidad AND activo = 1)
        OR EXISTS (SELECT 1 FROM Receta_Detalle WHERE id_unidad = OLD.id_unidad AND activo = 1)
      );
  END;
''');

    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_unidad_medida_before_delete
  BEFORE DELETE ON Unidad_Medida
  FOR EACH ROW
  BEGIN
    SELECT RAISE(ABORT, 'No se puede eliminar: tiene artículos o recetas que la usan')
    WHERE EXISTS (SELECT 1 FROM Articulo WHERE id_unidad = OLD.id_unidad AND activo = 1)
      OR EXISTS (SELECT 1 FROM Receta_Detalle WHERE id_unidad = OLD.id_unidad AND activo = 1);
  END;
''');

    // --- Compra ---
    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_compra_before_update
  BEFORE UPDATE ON Compra
  FOR EACH ROW
  BEGIN
    SELECT RAISE(ABORT, 'No se puede eliminar: tiene detalles de compra activos')
    WHERE NEW.activo = 0 AND OLD.activo = 1
      AND EXISTS (SELECT 1 FROM Detalle_Compra WHERE id_compra = OLD.id_compra AND activo = 1);
  END;
''');

    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_compra_before_delete
  BEFORE DELETE ON Compra
  FOR EACH ROW
  BEGIN
    SELECT RAISE(ABORT, 'No se puede eliminar: tiene detalles de compra activos')
    WHERE EXISTS (SELECT 1 FROM Detalle_Compra WHERE id_compra = OLD.id_compra AND activo = 1);
  END;
''');

    // --- Venta ---
    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_venta_before_update
  BEFORE UPDATE ON Venta
  FOR EACH ROW
  BEGIN
    SELECT RAISE(ABORT, 'No se puede eliminar: tiene detalles de venta activos')
    WHERE NEW.activo = 0 AND OLD.activo = 1
      AND EXISTS (SELECT 1 FROM Detalle_Venta WHERE id_venta = OLD.id_venta AND activo = 1);
  END;
''');

    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_venta_before_delete
  BEFORE DELETE ON Venta
  FOR EACH ROW
  BEGIN
    SELECT RAISE(ABORT, 'No se puede eliminar: tiene detalles de venta activos')
    WHERE EXISTS (SELECT 1 FROM Detalle_Venta WHERE id_venta = OLD.id_venta AND activo = 1);
  END;
''');

    // --- Receta ---
    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_receta_before_update
  BEFORE UPDATE ON Receta
  FOR EACH ROW
  BEGIN
    SELECT RAISE(ABORT, 'No se puede eliminar: tiene detalles o producciones activas')
    WHERE NEW.activo = 0 AND OLD.activo = 1
      AND (
        EXISTS (SELECT 1 FROM Receta_Detalle WHERE id_receta = OLD.id_receta AND activo = 1)
        OR EXISTS (SELECT 1 FROM Orden_Produccion WHERE id_receta = OLD.id_receta AND activo = 1)
      );
  END;
''');

    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_receta_before_delete
  BEFORE DELETE ON Receta
  FOR EACH ROW
  BEGIN
    SELECT RAISE(ABORT, 'No se puede eliminar: tiene detalles o producciones activas')
    WHERE EXISTS (SELECT 1 FROM Receta_Detalle WHERE id_receta = OLD.id_receta AND activo = 1)
      OR EXISTS (SELECT 1 FROM Orden_Produccion WHERE id_receta = OLD.id_receta AND activo = 1);
  END;
''');

    // --- Orden_Produccion ---
    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_orden_produccion_before_update
  BEFORE UPDATE ON Orden_Produccion
  FOR EACH ROW
  BEGIN
    SELECT RAISE(ABORT, 'No se puede eliminar: tiene consumos activos')
    WHERE NEW.activo = 0 AND OLD.activo = 1
      AND EXISTS (SELECT 1 FROM Orden_Produccion_Consumo WHERE id_orden_produccion = OLD.id_orden_produccion AND activo = 1);
  END;
''');

    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_orden_produccion_before_delete
  BEFORE DELETE ON Orden_Produccion
  FOR EACH ROW
  BEGIN
    SELECT RAISE(ABORT, 'No se puede eliminar: tiene consumos activos')
    WHERE EXISTS (SELECT 1 FROM Orden_Produccion_Consumo WHERE id_orden_produccion = OLD.id_orden_produccion AND activo = 1);
  END;
''');
  }

  // ============== MÉTODOS DE UTILIDAD ==============
  Future<int> insert(String table, Map<String, dynamic> data) async {
    final db = await database;
    return await db.insert(table, data);
  }

  Future<List<Map<String, dynamic>>> query(
    String table, {
    bool? distinct,
    List<String>? columns,
    String? where,
    List<Object?>? whereArgs,
    String? groupBy,
    String? having,
    String? orderBy,
    int? limit,
    int? offset,
  }) async {
    final db = await database;
    return await db.query(
      table,
      distinct: distinct,
      columns: columns,
      where: where,
      whereArgs: whereArgs,
      groupBy: groupBy,
      having: having,
      orderBy: orderBy,
      limit: limit,
      offset: offset,
    );
  }

  Future<int> update(
    String table,
    Map<String, dynamic> data, {
    String? where,
    List<Object?>? whereArgs,
    ConflictAlgorithm? conflictAlgorithm,
  }) async {
    final db = await database;
    return await db.update(
      table,
      data,
      where: where,
      whereArgs: whereArgs,
      conflictAlgorithm: conflictAlgorithm,
    );
  }

  Future<int> delete(
    String table, {
    String? where,
    List<Object?>? whereArgs,
  }) async {
    final db = await database;
    return await db.delete(table, where: where, whereArgs: whereArgs);
  }

  Future<T> transaction<T>(Future<T> Function(Transaction txn) action) async {
    final db = await database;
    return db.transaction<T>(action);
  }

  Future<void> execute(String sql, [List<Object?>? arguments]) async {
    final db = await database;
    await db.execute(sql, arguments);
  }

  // ============== ESQUEMA DE BASE DE DATOS  ==============
  Future _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE Unidad_Medida (
        id_unidad INTEGER PRIMARY KEY AUTOINCREMENT,
        nombre TEXT NOT NULL UNIQUE CHECK(nombre != ''),
        activo INTEGER DEFAULT 1,
        deleted_at TIMESTAMP DEFAULT NULL,
        updated_at TIMESTAMP DEFAULT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE Cliente (
        id_cliente INTEGER PRIMARY KEY AUTOINCREMENT,
        nombre TEXT NOT NULL CHECK(nombre != ''),
        apellido TEXT NOT NULL CHECK(apellido != ''),
        telefono TEXT,
        email TEXT UNIQUE,
        es_distribuidor INTEGER NOT NULL DEFAULT 0,
        activo INTEGER DEFAULT 1,
        deleted_at TIMESTAMP DEFAULT NULL,
        updated_at TIMESTAMP DEFAULT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE Proveedor (
        id_proveedor INTEGER PRIMARY KEY AUTOINCREMENT,
        nombre TEXT NOT NULL CHECK(nombre != ''),
        telefono TEXT,
        email TEXT UNIQUE,
        direccion TEXT,
        activo INTEGER DEFAULT 1,
        deleted_at TIMESTAMP DEFAULT NULL,
        updated_at TIMESTAMP DEFAULT NULL
      )
    ''');

    await db.execute('''
  CREATE TABLE Articulo (
    id_articulo INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre TEXT NOT NULL UNIQUE CHECK(nombre != ''),
    descripcion TEXT,
    tipo TEXT NOT NULL DEFAULT 'INSUMO' CHECK(tipo IN ('INSUMO', 'PRODUCTO_INTERMEDIO', 'PRODUCTO', 'INSUMO_PRODUCTO')),
    id_unidad INTEGER NOT NULL,
    costo_unitario REAL DEFAULT 0.0,
    precio_venta REAL DEFAULT 0.0,
    precio_distribuidor REAL NOT NULL DEFAULT 0.0,
    stock REAL DEFAULT 0.0,
    stock_minimo REAL NOT NULL DEFAULT 0,
    activo INTEGER DEFAULT 1,
    deleted_at TIMESTAMP DEFAULT NULL,
    updated_at TIMESTAMP DEFAULT NULL,
    FOREIGN KEY (id_unidad) REFERENCES Unidad_Medida (id_unidad)
      ON DELETE RESTRICT ON UPDATE CASCADE
  )
''');

    await _createAjusteInventarioTable(db);

    // Compras
    await db.execute('''
      CREATE TABLE Compra(
        id_compra INTEGER PRIMARY KEY AUTOINCREMENT,
        id_proveedor INTEGER NOT NULL,
        fecha DATETIME NOT NULL,
        detalles TEXT,
        pagado BOOLEAN DEFAULT 0,
        activo INTEGER DEFAULT 1,
        deleted_at TIMESTAMP DEFAULT NULL,
        updated_at TIMESTAMP DEFAULT NULL,
        FOREIGN KEY (id_proveedor) REFERENCES Proveedor (id_proveedor)
      )
    ''');

    await db.execute('''
  CREATE TABLE Detalle_Compra (
    id_detalle_compra INTEGER PRIMARY KEY AUTOINCREMENT,
    id_compra INTEGER NOT NULL,
    id_articulo INTEGER NOT NULL,
    cantidad REAL NOT NULL CHECK(cantidad > 0),
    precio_unitario_compra REAL NOT NULL,
    activo INTEGER DEFAULT 1,
    deleted_at TIMESTAMP DEFAULT NULL,
    updated_at TIMESTAMP DEFAULT NULL,
    FOREIGN KEY (id_compra) REFERENCES Compra (id_compra) ON DELETE RESTRICT,
    FOREIGN KEY (id_articulo) REFERENCES Articulo (id_articulo) ON DELETE RESTRICT
  )
''');

    //Ventas

    await db.execute('''
      CREATE TABLE Venta (
        id_venta INTEGER PRIMARY KEY AUTOINCREMENT,
        id_cliente INTEGER NOT NULL,
        fecha DATETIME NOT NULL,
        detalles TEXT,
        pagado BOOLEAN DEFAULT 0,
        estado TEXT NOT NULL DEFAULT 'pendiente' CHECK (estado IN ('pendiente', 'completado', 'cancelado')),
        activo INTEGER DEFAULT 1,
        deleted_at TIMESTAMP DEFAULT NULL,
        updated_at TIMESTAMP DEFAULT NULL,
        FOREIGN KEY (id_cliente) REFERENCES Cliente (id_cliente) ON DELETE RESTRICT
      )
    ''');

    await db.execute('''
  CREATE TABLE Detalle_Venta (
    id_detalle_venta INTEGER PRIMARY KEY AUTOINCREMENT,
    id_venta INTEGER NOT NULL,
    id_articulo INTEGER NOT NULL,
    cantidad REAL NOT NULL CHECK(cantidad > 0),
    precio_unitario_venta REAL NOT NULL,
    costo_unitario_venta REAL DEFAULT NULL,
    activo INTEGER DEFAULT 1,
    deleted_at TIMESTAMP DEFAULT NULL,
    updated_at TIMESTAMP DEFAULT NULL,
    FOREIGN KEY (id_venta) REFERENCES Venta (id_venta) ON DELETE RESTRICT,
    FOREIGN KEY (id_articulo) REFERENCES Articulo (id_articulo) ON DELETE RESTRICT,
    UNIQUE(id_venta, id_articulo)
  )
''');

    await _createAbonoVentaTable(db);
    await _createCajaTables(db);

    //RECETA

    await db.execute('''
      CREATE TABLE Receta(
      id_receta INTEGER PRIMARY KEY AUTOINCREMENT,
      id_articulo_producto INTEGER NOT NULL,
      nombre TEXT NOT NULL,
      cantidad_base REAL NOT NULL,
      activo INTEGER DEFAULT 1,
      deleted_at TIMESTAMP DEFAULT NULL,
      updated_at TIMESTAMP DEFAULT NULL,
      FOREIGN KEY (id_articulo_producto) REFERENCES Articulo (id_articulo)
      )
    ''');

    await db.execute('''
      CREATE TABLE Receta_Detalle(
        id_receta_detalle INTEGER PRIMARY KEY AUTOINCREMENT,
        id_receta INTEGER NOT NULL,
        id_articulo_componente INTEGER NOT NULL,
        cantidad REAL NOT NULL,
        id_unidad INTEGER NOT NULL,
        activo INTEGER DEFAULT 1,
        deleted_at TIMESTAMP DEFAULT NULL,
        updated_at TIMESTAMP DEFAULT NULL,
        FOREIGN KEY (id_receta) REFERENCES Receta (id_receta),
        FOREIGN KEY (id_articulo_componente) REFERENCES Articulo (id_articulo),
        FOREIGN KEY (id_unidad) REFERENCES Unidad_Medida (id_unidad)
      )
    ''');

    //Produccion
    await db.execute('''
  CREATE TABLE Orden_Produccion (
    id_orden_produccion INTEGER PRIMARY KEY AUTOINCREMENT,
    id_receta INTEGER NOT NULL,
    cantidad_producida REAL NOT NULL CHECK(cantidad_producida > 0),
    fecha DATETIME NOT NULL,
    costo_total_produccion REAL DEFAULT 0.0,
    notas TEXT,
    activo INTEGER DEFAULT 1,
    deleted_at TIMESTAMP DEFAULT NULL,
    updated_at TIMESTAMP DEFAULT NULL,
    FOREIGN KEY (id_receta) REFERENCES Receta (id_receta) ON DELETE RESTRICT
  )
''');

    await db.execute('''
  CREATE TABLE Orden_Produccion_Consumo(
    id_consumo INTEGER PRIMARY KEY AUTOINCREMENT,
    id_orden_produccion INTEGER NOT NULL,
    id_articulo INTEGER NOT NULL,
    cantidad_usada REAL DEFAULT 0.0 CHECK(cantidad_usada >= 0),
    costo_articulo_momento REAL DEFAULT 0.0,
    activo INTEGER DEFAULT 1,
    deleted_at TIMESTAMP DEFAULT NULL,
    updated_at TIMESTAMP DEFAULT NULL,
    FOREIGN KEY (id_orden_produccion) REFERENCES Orden_Produccion (id_orden_produccion) ON DELETE RESTRICT,
    FOREIGN KEY (id_articulo) REFERENCES Articulo (id_articulo) ON DELETE RESTRICT
  )
''');

    // --- Búsquedas por nombre ---
    await db.execute('CREATE INDEX idx_articulo_nombre ON Articulo(nombre)');
    await db.execute(
      'CREATE INDEX idx_cliente_nombre ON Cliente(nombre, apellido)',
    );
    await db.execute('CREATE INDEX idx_proveedor_nombre ON Proveedor(nombre)');

    // --- Fechas (reportes mensuales/anuales) ---
    await db.execute('CREATE INDEX idx_compra_fecha ON Compra(fecha)');
    await db.execute('CREATE INDEX idx_venta_fecha ON Venta(fecha)');
    await db.execute(
      'CREATE INDEX idx_orden_prod_fecha ON Orden_Produccion(fecha)',
    );

    // --- Claves foráneas (JOINs frecuentes) ---
    await db.execute('CREATE INDEX idx_articulo_unidad ON Articulo(id_unidad)');
    await db.execute(
      'CREATE INDEX idx_compra_proveedor ON Compra(id_proveedor)',
    );
    await db.execute('CREATE INDEX idx_venta_cliente ON Venta(id_cliente)');
    await db.execute(
      'CREATE INDEX idx_detalle_compra_compra ON Detalle_Compra(id_compra)',
    );
    await db.execute(
      'CREATE INDEX idx_detalle_compra_articulo ON Detalle_Compra(id_articulo)',
    );
    await db.execute(
      'CREATE INDEX idx_detalle_venta_venta ON Detalle_Venta(id_venta)',
    );
    await db.execute(
      'CREATE INDEX idx_detalle_venta_articulo ON Detalle_Venta(id_articulo)',
    );
    await db.execute(
      'CREATE INDEX idx_receta_producto ON Receta(id_articulo_producto)',
    );
    await db.execute(
      'CREATE INDEX idx_receta_detalle_receta ON Receta_Detalle(id_receta)',
    );
    await db.execute(
      'CREATE INDEX idx_receta_detalle_componente ON Receta_Detalle(id_articulo_componente)',
    );
    await db.execute(
      'CREATE INDEX idx_orden_prod_receta ON Orden_Produccion(id_receta)',
    );
    await db.execute(
      'CREATE INDEX idx_orden_prod_consumo_orden ON Orden_Produccion_Consumo(id_orden_produccion)',
    );
    await db.execute(
      'CREATE INDEX idx_orden_prod_consumo_articulo ON Orden_Produccion_Consumo(id_articulo)',
    );

    // --- Estados y tipos (filtros comunes) ---
    await db.execute('CREATE INDEX idx_venta_estado ON Venta(estado)');
    await db.execute('CREATE INDEX idx_articulo_tipo ON Articulo(tipo)');
    await db.execute('CREATE INDEX idx_compra_pagado ON Compra(pagado)');
    await db.execute('CREATE INDEX idx_venta_pagado ON Venta(pagado)');

    // Views
    await _createViews(db);

    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_validar_stock_venta
  BEFORE INSERT ON Detalle_Venta
  BEGIN
    SELECT CASE
      WHEN (SELECT IFNULL(stock, 0) FROM Articulo WHERE id_articulo = NEW.id_articulo) < NEW.cantidad
      THEN RAISE(ABORT, 'Stock insuficiente para registrar la venta')
    END;
  END;
''');

    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_validar_stock_produccion
  BEFORE INSERT ON Orden_Produccion_Consumo
  BEGIN
    SELECT CASE
      WHEN (SELECT IFNULL(stock, 0) FROM Articulo WHERE id_articulo = NEW.id_articulo) < NEW.cantidad_usada
      THEN RAISE(ABORT, 'Stock insuficiente para consumo en producción')
    END;
  END;
''');

    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_compra_insert
  AFTER INSERT ON Detalle_Compra
  BEGIN
    UPDATE Articulo
    SET 
      stock = stock + NEW.cantidad,
      costo_unitario = (stock * costo_unitario + NEW.cantidad * NEW.precio_unitario_compra) / (stock + NEW.cantidad)
    WHERE id_articulo = NEW.id_articulo;
  END;
''');

    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_compra_update
  AFTER UPDATE ON Detalle_Compra
  WHEN OLD.cantidad != NEW.cantidad
  BEGIN
    UPDATE Articulo
    SET stock = stock - OLD.cantidad + NEW.cantidad
    WHERE id_articulo = NEW.id_articulo;
  END;
''');

    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_compra_delete
  AFTER DELETE ON Detalle_Compra
  BEGIN
    UPDATE Articulo
    SET stock = stock - OLD.cantidad
    WHERE id_articulo = OLD.id_articulo;
  END;
''');

    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_venta_insert
  AFTER INSERT ON Detalle_Venta
  BEGIN
    UPDATE Articulo
    SET stock = stock - NEW.cantidad
    WHERE id_articulo = NEW.id_articulo;
  END;
''');

    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_venta_update
  AFTER UPDATE ON Detalle_Venta
  WHEN OLD.cantidad != NEW.cantidad
  BEGIN
    UPDATE Articulo
    SET stock = stock + OLD.cantidad - NEW.cantidad
    WHERE id_articulo = NEW.id_articulo;
  END;
''');

    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_venta_delete
  AFTER DELETE ON Detalle_Venta
  BEGIN
    UPDATE Articulo
    SET stock = stock + OLD.cantidad
    WHERE id_articulo = OLD.id_articulo;
  END;
''');

    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_prod_consumo_insert
  AFTER INSERT ON Orden_Produccion_Consumo
  BEGIN
    UPDATE Articulo
    SET stock = stock - NEW.cantidad_usada
    WHERE id_articulo = NEW.id_articulo;
  END;
''');

    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_prod_consumo_update
  AFTER UPDATE ON Orden_Produccion_Consumo
  WHEN OLD.cantidad_usada != NEW.cantidad_usada
  BEGIN
    UPDATE Articulo
    SET stock = stock + OLD.cantidad_usada - NEW.cantidad_usada
    WHERE id_articulo = NEW.id_articulo;
  END;
''');

    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_prod_consumo_delete
  AFTER DELETE ON Orden_Produccion_Consumo
  BEGIN
    UPDATE Articulo
    SET stock = stock + OLD.cantidad_usada
    WHERE id_articulo = OLD.id_articulo;
  END;
''');

    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_orden_prod_insert
  AFTER INSERT ON Orden_Produccion
  BEGIN
    UPDATE Articulo
    SET stock = stock + NEW.cantidad_producida
    WHERE id_articulo = (
      SELECT id_articulo_producto 
      FROM Receta 
      WHERE id_receta = NEW.id_receta
    );
  END;
''');

    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_orden_prod_update
  AFTER UPDATE ON Orden_Produccion
  WHEN OLD.cantidad_producida != NEW.cantidad_producida
  BEGIN
    UPDATE Articulo
    SET stock = stock - OLD.cantidad_producida + NEW.cantidad_producida
    WHERE id_articulo = (
      SELECT id_articulo_producto 
      FROM Receta 
      WHERE id_receta = NEW.id_receta
    );
  END;
''');

    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_orden_prod_delete
  AFTER DELETE ON Orden_Produccion
  BEGIN
    UPDATE Articulo
    SET stock = stock - OLD.cantidad_producida
    WHERE id_articulo = (
      SELECT id_articulo_producto 
      FROM Receta 
      WHERE id_receta = OLD.id_receta
    );
  END;
''');

    // ===================================================================
    // TRIGGERS DE PROTECCIÓN: impedir soft delete / hard delete
    // cuando existen registros hijos activos
    // ===================================================================

    // --- Cliente ---
    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_cliente_before_update
  BEFORE UPDATE ON Cliente
  FOR EACH ROW
  BEGIN
    SELECT RAISE(ABORT, 'No se puede eliminar: tiene ventas activas asociadas')
    WHERE NEW.activo = 0 AND OLD.activo = 1
      AND EXISTS (SELECT 1 FROM Venta WHERE id_cliente = OLD.id_cliente AND activo = 1);
  END;
''');

    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_cliente_before_delete
  BEFORE DELETE ON Cliente
  FOR EACH ROW
  BEGIN
    SELECT RAISE(ABORT, 'No se puede eliminar: tiene ventas activas asociadas')
    WHERE EXISTS (SELECT 1 FROM Venta WHERE id_cliente = OLD.id_cliente AND activo = 1);
  END;
''');

    // --- Proveedor ---
    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_proveedor_before_update
  BEFORE UPDATE ON Proveedor
  FOR EACH ROW
  BEGIN
    SELECT RAISE(ABORT, 'No se puede eliminar: tiene compras activas asociadas')
    WHERE NEW.activo = 0 AND OLD.activo = 1
      AND EXISTS (SELECT 1 FROM Compra WHERE id_proveedor = OLD.id_proveedor AND activo = 1);
  END;
''');

    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_proveedor_before_delete
  BEFORE DELETE ON Proveedor
  FOR EACH ROW
  BEGIN
    SELECT RAISE(ABORT, 'No se puede eliminar: tiene compras activas asociadas')
    WHERE EXISTS (SELECT 1 FROM Compra WHERE id_proveedor = OLD.id_proveedor AND activo = 1);
  END;
''');

    // --- Articulo ---
    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_articulo_before_update
  BEFORE UPDATE ON Articulo
  FOR EACH ROW
  BEGIN
    SELECT RAISE(ABORT, 'No se puede eliminar: tiene registros asociados')
    WHERE NEW.activo = 0 AND OLD.activo = 1
      AND (
        EXISTS (SELECT 1 FROM Detalle_Venta WHERE id_articulo = OLD.id_articulo AND activo = 1)
        OR EXISTS (SELECT 1 FROM Detalle_Compra WHERE id_articulo = OLD.id_articulo AND activo = 1)
        OR EXISTS (SELECT 1 FROM Receta WHERE id_articulo_producto = OLD.id_articulo AND activo = 1)
        OR EXISTS (SELECT 1 FROM Receta_Detalle WHERE id_articulo_componente = OLD.id_articulo AND activo = 1)
        OR EXISTS (SELECT 1 FROM Orden_Produccion_Consumo WHERE id_articulo = OLD.id_articulo AND activo = 1)
      );
  END;
''');

    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_articulo_before_delete
  BEFORE DELETE ON Articulo
  FOR EACH ROW
  BEGIN
    SELECT RAISE(ABORT, 'No se puede eliminar: tiene registros asociados')
    WHERE EXISTS (SELECT 1 FROM Detalle_Venta WHERE id_articulo = OLD.id_articulo AND activo = 1)
      OR EXISTS (SELECT 1 FROM Detalle_Compra WHERE id_articulo = OLD.id_articulo AND activo = 1)
      OR EXISTS (SELECT 1 FROM Receta WHERE id_articulo_producto = OLD.id_articulo AND activo = 1)
      OR EXISTS (SELECT 1 FROM Receta_Detalle WHERE id_articulo_componente = OLD.id_articulo AND activo = 1)
      OR EXISTS (SELECT 1 FROM Orden_Produccion_Consumo WHERE id_articulo = OLD.id_articulo AND activo = 1);
  END;
''');

    // --- Unidad_Medida ---
    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_unidad_medida_before_update
  BEFORE UPDATE ON Unidad_Medida
  FOR EACH ROW
  BEGIN
    SELECT RAISE(ABORT, 'No se puede eliminar: tiene artículos o recetas que la usan')
    WHERE NEW.activo = 0 AND OLD.activo = 1
      AND (
        EXISTS (SELECT 1 FROM Articulo WHERE id_unidad = OLD.id_unidad AND activo = 1)
        OR EXISTS (SELECT 1 FROM Receta_Detalle WHERE id_unidad = OLD.id_unidad AND activo = 1)
      );
  END;
''');

    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_unidad_medida_before_delete
  BEFORE DELETE ON Unidad_Medida
  FOR EACH ROW
  BEGIN
    SELECT RAISE(ABORT, 'No se puede eliminar: tiene artículos o recetas que la usan')
    WHERE EXISTS (SELECT 1 FROM Articulo WHERE id_unidad = OLD.id_unidad AND activo = 1)
      OR EXISTS (SELECT 1 FROM Receta_Detalle WHERE id_unidad = OLD.id_unidad AND activo = 1);
  END;
''');

    // --- Compra ---
    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_compra_before_update
  BEFORE UPDATE ON Compra
  FOR EACH ROW
  BEGIN
    SELECT RAISE(ABORT, 'No se puede eliminar: tiene detalles de compra activos')
    WHERE NEW.activo = 0 AND OLD.activo = 1
      AND EXISTS (SELECT 1 FROM Detalle_Compra WHERE id_compra = OLD.id_compra AND activo = 1);
  END;
''');

    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_compra_before_delete
  BEFORE DELETE ON Compra
  FOR EACH ROW
  BEGIN
    SELECT RAISE(ABORT, 'No se puede eliminar: tiene detalles de compra activos')
    WHERE EXISTS (SELECT 1 FROM Detalle_Compra WHERE id_compra = OLD.id_compra AND activo = 1);
  END;
''');

    // --- Venta ---
    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_venta_before_update
  BEFORE UPDATE ON Venta
  FOR EACH ROW
  BEGIN
    SELECT RAISE(ABORT, 'No se puede eliminar: tiene detalles de venta activos')
    WHERE NEW.activo = 0 AND OLD.activo = 1
      AND EXISTS (SELECT 1 FROM Detalle_Venta WHERE id_venta = OLD.id_venta AND activo = 1);
  END;
''');

    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_venta_before_delete
  BEFORE DELETE ON Venta
  FOR EACH ROW
  BEGIN
    SELECT RAISE(ABORT, 'No se puede eliminar: tiene detalles de venta activos')
    WHERE EXISTS (SELECT 1 FROM Detalle_Venta WHERE id_venta = OLD.id_venta AND activo = 1);
  END;
''');

    // --- Receta ---
    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_receta_before_update
  BEFORE UPDATE ON Receta
  FOR EACH ROW
  BEGIN
    SELECT RAISE(ABORT, 'No se puede eliminar: tiene detalles o producciones activas')
    WHERE NEW.activo = 0 AND OLD.activo = 1
      AND (
        EXISTS (SELECT 1 FROM Receta_Detalle WHERE id_receta = OLD.id_receta AND activo = 1)
        OR EXISTS (SELECT 1 FROM Orden_Produccion WHERE id_receta = OLD.id_receta AND activo = 1)
      );
  END;
''');

    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_receta_before_delete
  BEFORE DELETE ON Receta
  FOR EACH ROW
  BEGIN
    SELECT RAISE(ABORT, 'No se puede eliminar: tiene detalles o producciones activas')
    WHERE EXISTS (SELECT 1 FROM Receta_Detalle WHERE id_receta = OLD.id_receta AND activo = 1)
      OR EXISTS (SELECT 1 FROM Orden_Produccion WHERE id_receta = OLD.id_receta AND activo = 1);
  END;
''');

    // --- Orden_Produccion ---
    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_orden_produccion_before_update
  BEFORE UPDATE ON Orden_Produccion
  FOR EACH ROW
  BEGIN
    SELECT RAISE(ABORT, 'No se puede eliminar: tiene consumos activos')
    WHERE NEW.activo = 0 AND OLD.activo = 1
      AND EXISTS (SELECT 1 FROM Orden_Produccion_Consumo WHERE id_orden_produccion = OLD.id_orden_produccion AND activo = 1);
  END;
''');

    await db.execute('''
  CREATE TRIGGER IF NOT EXISTS trg_orden_produccion_before_delete
  BEFORE DELETE ON Orden_Produccion
  FOR EACH ROW
  BEGIN
    SELECT RAISE(ABORT, 'No se puede eliminar: tiene consumos activos')
    WHERE EXISTS (SELECT 1 FROM Orden_Produccion_Consumo WHERE id_orden_produccion = OLD.id_orden_produccion AND activo = 1);
  END;
''');
  }
}
