/// Compras iniciales usadas por `seedDatabase`.
///
/// ARCHIVO GENERADO por `tool/importar_gastos.py` a partir de
/// `Cafe 2.0 - Gastos y Ganancias_.csv`. Vuelve a ejecutar el script para regenerarlo.
///
/// Las entidades se agrupan por su id: varias filas con el mismo id producen
/// una sola compra con varios detalles. Los nombres de proveedor/cliente y
/// de artículo deben coincidir con los catálogos del seed.
List<CompraInicial> comprasIniciales() => _comprasIniciales;

const List<CompraInicial> _comprasIniciales = [
  CompraInicial(
    proveedor: 'Vicente',
    fecha: '2023-12-28T09:00:00.000',
    detalles: 'Cafe que se le dio a mi abue un cuarto',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Merma',
        cantidad: 1.0,
        precioUnitarioCompra: 60.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2023-12-29T09:00:00.000',
    detalles: 'Cafe cordoba 2 paquetes',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 120.0,
        precioUnitarioCompra: 6.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2023-12-29T09:00:00.000',
    detalles: 'Café cordoba 1 bolsa',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 60.0,
        precioUnitarioCompra: 6.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Vicente',
    fecha: '2023-12-29T09:00:00.000',
    detalles: 'Se le deben 20 a la tienda por cambio',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Merma',
        cantidad: 1.0,
        precioUnitarioCompra: 20.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2023-12-29T09:00:00.000',
    detalles: 'café cordoba 5 bolsas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 300.0,
        precioUnitarioCompra: 6.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2023-12-29T09:00:00.000',
    detalles: 'café cordoba 3',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 180.0,
        precioUnitarioCompra: 5.3,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Miliano',
    fecha: '2023-12-31T09:00:00.000',
    detalles: 'café comprado a milio 40kg',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 40.0,
        precioUnitarioCompra: 125.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Miliano',
    fecha: '2023-12-31T09:00:00.000',
    detalles: 'pago a milio',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Salario',
        cantidad: 1.0,
        precioUnitarioCompra: 500.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Vicente',
    fecha: '2024-01-01T09:00:00.000',
    detalles: 'A Vicente le faltaron 30',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Merma',
        cantidad: 1.0,
        precioUnitarioCompra: 30.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2024-01-05T09:00:00.000',
    detalles: '6 kilos de cafe comprados a no se quien pero estaban sucio',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 6.0,
        precioUnitarioCompra: 116.67,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2024-01-05T09:00:00.000',
    detalles: '10 bolsas cafe cordoba',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 5.73,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2024-01-05T09:00:00.000',
    detalles: 'Bolsas papel y plastico',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Bolsas',
        cantidad: 1.0,
        precioUnitarioCompra: 216.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Miliano',
    fecha: '2024-01-13T09:00:00.000',
    detalles: 'Pago milio 200',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Salario',
        cantidad: 1.0,
        precioUnitarioCompra: 200.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Miliano',
    fecha: '2024-01-16T09:00:00.000',
    detalles: '50 kilos de café pagado a milio',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 50.0,
        precioUnitarioCompra: 125.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Vicente',
    fecha: '2024-01-23T09:00:00.000',
    detalles: 'se le pago a Vicente 1380',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Salario',
        cantidad: 1.0,
        precioUnitarioCompra: 1380.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Bolas Zacoalco',
    fecha: '2024-01-24T09:00:00.000',
    detalles: 'Garbazon 50 mas la deuda de sofia',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Bolita',
        cantidad: 50.0,
        precioUnitarioCompra: 78.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2024-01-27T09:00:00.000',
    detalles: 'Café cordoba 13 bolsas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 780.0,
        precioUnitarioCompra: 5.73,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Miliano',
    fecha: '2024-01-27T09:00:00.000',
    detalles: 'pagarle a milio',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Salario',
        cantidad: 1.0,
        precioUnitarioCompra: 200.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2024-01-30T09:00:00.000',
    detalles: 'café cordoba',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 780.0,
        precioUnitarioCompra: 5.73,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Miliano',
    fecha: '2024-01-30T09:00:00.000',
    detalles: '50 kilos que trago milio 125',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 50.0,
        precioUnitarioCompra: 125.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2024-01-31T09:00:00.000',
    detalles: 'Bolsas papel',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Bolsas',
        cantidad: 1.0,
        precioUnitarioCompra: 266.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Bolas Zacoalco',
    fecha: '2024-01-31T09:00:00.000',
    detalles: '100k de bolita',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Bolita',
        cantidad: 100.0,
        precioUnitarioCompra: 26.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2024-02-08T09:00:00.000',
    detalles: 'café en bola',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 60.0,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Miliano',
    fecha: '2024-02-12T09:00:00.000',
    detalles: '50kl de café de milio',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 50.0,
        precioUnitarioCompra: 125.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Padre Don Cegas',
    fecha: '2024-02-20T09:00:00.000',
    detalles: 'Café que trajo el padre',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 5.0,
        precioUnitarioCompra: 100.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Miliano',
    fecha: '2024-02-20T09:00:00.000',
    detalles: 'Salario Milio',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Salario',
        cantidad: 1.0,
        precioUnitarioCompra: 500.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2024-02-24T09:00:00.000',
    detalles: 'café cordoba',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 300.0,
        precioUnitarioCompra: 5.73,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Miliano',
    fecha: '2024-02-27T09:00:00.000',
    detalles: 'café que milio llevo a limpiar fueron 20 kg',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Trabajo/partes/No Merma',
        cantidad: 1.0,
        precioUnitarioCompra: 150.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Padre Don Cegas',
    fecha: '2024-02-29T09:00:00.000',
    detalles: 'Café que se le compro al padre',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 5.0,
        precioUnitarioCompra: 100.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2024-03-01T09:00:00.000',
    detalles: 'Pago a los 5 empleados/socios',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Salario',
        cantidad: 5.0,
        precioUnitarioCompra: 400.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Miliano',
    fecha: '2024-03-05T09:00:00.000',
    detalles: '50 kilos de café comprado a milio',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 50.0,
        precioUnitarioCompra: 125.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2024-03-12T09:00:00.000',
    detalles: '10 bolsas de café cordoba',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 5.73,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Vicente',
    fecha: '2024-03-12T09:00:00.000',
    detalles: 'Cafe bola que compro vicente',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 5.0,
        precioUnitarioCompra: 100.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Vicente',
    fecha: '2024-03-15T09:00:00.000',
    detalles: 'Se le presto 5000 a Vicente',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Prestamo',
        cantidad: 1.0,
        precioUnitarioCompra: 5000.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2024-03-23T09:00:00.000',
    detalles: 'Entradas expo',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Prestamo',
        cantidad: 3.0,
        precioUnitarioCompra: 130.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2024-03-23T09:00:00.000',
    detalles: '500 de cafe',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 1.0,
        precioUnitarioCompra: 500.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2024-03-23T09:00:00.000',
    detalles: '1000 cacao',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Merma',
        cantidad: 1.0,
        precioUnitarioCompra: 1000.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2024-03-26T09:00:00.000',
    detalles: 'café cordoba 13 bolsas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 780.0,
        precioUnitarioCompra: 5.73,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2024-03-26T09:00:00.000',
    detalles: 'café de una señora',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 8.0,
        precioUnitarioCompra: 121.88,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Miliano',
    fecha: '2024-03-26T09:00:00.000',
    detalles: 'Cafe que se le compro a milio',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 9.0,
        precioUnitarioCompra: 120.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Miliano',
    fecha: '2024-03-27T09:00:00.000',
    detalles: '100 kilos que se le compro a milio',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 100.0,
        precioUnitarioCompra: 120.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2024-04-06T09:00:00.000',
    detalles: 'Cafe cordoba',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 5.73,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2024-04-06T09:00:00.000',
    detalles: 'Bolsa de Papael',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Bolsas',
        cantidad: 1.0,
        precioUnitarioCompra: 84.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Vicente',
    fecha: '2024-04-10T09:00:00.000',
    detalles: 'Se compro 5 kilos de nuez para su reventa',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Merma',
        cantidad: 5.0,
        precioUnitarioCompra: 250.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2024-04-10T09:00:00.000',
    detalles: 'se compró café verde',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 4.0,
        precioUnitarioCompra: 125.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Tecnologia de empaques flexibles',
    fecha: '2024-04-10T09:00:00.000',
    detalles: 'Bolsas nuevas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Bolsas',
        cantidad: 1.0,
        precioUnitarioCompra: 3423.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Miliano',
    fecha: '2024-04-13T09:00:00.000',
    detalles: '150 kilos que se compró a milio a 115 el kilo',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 150.0,
        precioUnitarioCompra: 115.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Bolas Zacoalco',
    fecha: '2024-04-15T09:00:00.000',
    detalles: 'Se compro bolita',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Bolita',
        cantidad: 25.0,
        precioUnitarioCompra: 26.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2024-04-20T09:00:00.000',
    detalles: 'Se compro lena',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Gas',
        cantidad: 1.0,
        precioUnitarioCompra: 500.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2024-04-20T09:00:00.000',
    detalles: 'Se comrpo cafe cordoba',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 5.73,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2024-04-27T09:00:00.000',
    detalles: 'se compraron 10 kilos de cafe',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 10.0,
        precioUnitarioCompra: 150.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2024-04-28T09:00:00.000',
    detalles: 'Cafe cordoba',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 5.83,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2024-05-10T09:00:00.000',
    detalles: 'Cosa de gas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Gas',
        cantidad: 1.0,
        precioUnitarioCompra: 700.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Tecnologia de empaques flexibles',
    fecha: '2024-05-11T09:00:00.000',
    detalles: 'Bolsas de cafe y envio',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Bolsas',
        cantidad: 1.0,
        precioUnitarioCompra: 3950.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Gas',
    fecha: '2024-05-17T09:00:00.000',
    detalles: 'refill cilindro y comprar nuevo cilindro',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Gas',
        cantidad: 1.0,
        precioUnitarioCompra: 1520.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2024-05-18T09:00:00.000',
    detalles: 'café Cordova',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 5.73,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2024-05-21T09:00:00.000',
    detalles: 'Pago a alondra',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Salario',
        cantidad: 1.0,
        precioUnitarioCompra: 1500.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2024-05-27T09:00:00.000',
    detalles: 'comprar 200 kilos de cafe',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 200.0,
        precioUnitarioCompra: 115.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2024-05-30T09:00:00.000',
    detalles: 'Comprar 50 kilos de cafe',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 50.0,
        precioUnitarioCompra: 110.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2024-06-01T09:00:00.000',
    detalles: 'Cafe cordoba',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 5.73,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2024-06-15T09:00:00.000',
    detalles: 'café Cordova',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 5.73,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Gas',
    fecha: '2024-06-18T09:00:00.000',
    detalles: 'refill tanque chiquito',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Gas',
        cantidad: 1.0,
        precioUnitarioCompra: 95.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2024-06-21T09:00:00.000',
    detalles: 'pago trabajadores',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Salario',
        cantidad: 5.0,
        precioUnitarioCompra: 1000.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Bolas Zacoalco',
    fecha: '2024-06-26T09:00:00.000',
    detalles: 'compra de bolita',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Bolita',
        cantidad: 50.0,
        precioUnitarioCompra: 26.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Vicente',
    fecha: '2024-06-28T09:00:00.000',
    detalles: 'Pago cafe que compro vicente',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 2.0,
        precioUnitarioCompra: 100.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2024-06-29T09:00:00.000',
    detalles: 'café Cordova mitad',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 300.0,
        precioUnitarioCompra: 5.73,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Tecnologia de empaques flexibles',
    fecha: '2024-07-03T09:00:00.000',
    detalles: '600 bolsas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Bolsas',
        cantidad: 1.0,
        precioUnitarioCompra: 4210.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2024-07-09T09:00:00.000',
    detalles: '15 kilos de café a la señora de los chavez',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 15.0,
        precioUnitarioCompra: 120.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2024-07-13T09:00:00.000',
    detalles: 'café Cordova mitad',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 300.0,
        precioUnitarioCompra: 5.73,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2024-07-15T09:00:00.000',
    detalles: 'Cafe de un senor de quien sabe donde 14 kilos',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 14.0,
        precioUnitarioCompra: 120.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2024-07-27T09:00:00.000',
    detalles: 'Cafecordova 10 bolsas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 5.73,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2024-08-01T09:00:00.000',
    detalles: 'pago trabajadores',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Salario',
        cantidad: 5.0,
        precioUnitarioCompra: 1000.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Gas',
    fecha: '2024-08-02T09:00:00.000',
    detalles: 'Refill tanque de gas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Gas',
        cantidad: 15.0,
        precioUnitarioCompra: 40.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Llamas',
    fecha: '2024-08-08T09:00:00.000',
    detalles: 'Cafe llamas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 25.0,
        precioUnitarioCompra: 124.8,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Tecnologia de empaques flexibles',
    fecha: '2024-08-15T09:00:00.000',
    detalles: '600 bolsas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Bolsas',
        cantidad: 1.0,
        precioUnitarioCompra: 4200.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2024-08-17T09:00:00.000',
    detalles: 'café Cordova 10 bolsas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 5.73,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Bolas Zacoalco',
    fecha: '2024-08-17T09:00:00.000',
    detalles: 'bolita',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Bolita',
        cantidad: 50.0,
        precioUnitarioCompra: 30.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Llamas',
    fecha: '2024-08-29T09:00:00.000',
    detalles: '36 kilos de llamas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 36.0,
        precioUnitarioCompra: 120.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2024-09-03T09:00:00.000',
    detalles: 'café Cordova 10 bolsas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 5.73,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Miliano',
    fecha: '2024-09-08T09:00:00.000',
    detalles: '100 kilos de cafe a 100 pesos',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 100.0,
        precioUnitarioCompra: 100.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Bolas Zacoalco',
    fecha: '2024-09-20T09:00:00.000',
    detalles: 'Compra bolia zacoalco 30 el kilo',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Bolita',
        cantidad: 50.0,
        precioUnitarioCompra: 30.6,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2024-09-28T09:00:00.000',
    detalles: 'café Cordova 10 bolsas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 5.73,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2024-10-01T09:00:00.000',
    detalles: 'Pago a trabajadores',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Salario',
        cantidad: 5.0,
        precioUnitarioCompra: 1000.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Gas',
    fecha: '2024-10-04T09:00:00.000',
    detalles: 'Refil tanque de gas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Gas',
        cantidad: 1.0,
        precioUnitarioCompra: 566.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Tecnologia de empaques flexibles',
    fecha: '2024-10-08T09:00:00.000',
    detalles: 'Bolsas Solo de a cuarto',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Bolsas',
        cantidad: 1.0,
        precioUnitarioCompra: 3116.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2024-10-13T09:00:00.000',
    detalles: 'café Cordova 10 bolsas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 5.73,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Gas',
    fecha: '2024-10-14T09:00:00.000',
    detalles: 'reparación gas y reparación servidor',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Gas',
        cantidad: 1.0,
        precioUnitarioCompra: 340.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Cafiver',
    fecha: '2024-11-01T09:00:00.000',
    detalles: 'Dos costales Cafiver 79 kilos cada uno',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 158.0,
        precioUnitarioCompra: 108.86,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2024-11-05T09:00:00.000',
    detalles: 'pago trabajadores',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Salario',
        cantidad: 4.0,
        precioUnitarioCompra: 1000.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2024-11-09T09:00:00.000',
    detalles: 'Cafe Cordova 10 bolsas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 5.73,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Bolas Zacoalco',
    fecha: '2024-11-19T09:00:00.000',
    detalles: '50 kilos de bolita',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Bolita',
        cantidad: 50.0,
        precioUnitarioCompra: 25.5,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2024-11-22T09:00:00.000',
    detalles: 'Nuevo Tostador',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Merma',
        cantidad: 1.0,
        precioUnitarioCompra: 2500.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2024-11-23T09:00:00.000',
    detalles: 'Cafe Cordova 10 bolsas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 5.73,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Tecnologia de empaques flexibles',
    fecha: '2024-11-27T09:00:00.000',
    detalles: '1000 bolsas Ruperto',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Bolsas',
        cantidad: 1.0,
        precioUnitarioCompra: 7.72,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Gas',
    fecha: '2024-11-30T09:00:00.000',
    detalles: 'Refill tanque de gas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Gas',
        cantidad: 1.0,
        precioUnitarioCompra: 600.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2024-12-02T09:00:00.000',
    detalles: 'Aguinaldo trabajadores',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Salario',
        cantidad: 5.0,
        precioUnitarioCompra: 2500.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2024-12-07T09:00:00.000',
    detalles: 'café Cordova 10 bolsas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 5.73,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Cafiver',
    fecha: '2024-12-12T09:00:00.000',
    detalles: 'Un Costal Cafiver 79 kilos',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 79.0,
        precioUnitarioCompra: 103.8,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2024-12-21T09:00:00.000',
    detalles: 'café Cordova 10 bolsas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 5.73,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Bolas Zacoalco',
    fecha: '2025-01-02T09:00:00.000',
    detalles: 'Garbazon 50 kilos a 31',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Bolita',
        cantidad: 50.0,
        precioUnitarioCompra: 31.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2025-01-03T09:00:00.000',
    detalles: 'Dinero trabajadores',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Salario',
        cantidad: 5.0,
        precioUnitarioCompra: 1100.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2025-01-04T09:00:00.000',
    detalles: 'Cafe cordoba',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 5.74,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2025-01-07T09:00:00.000',
    detalles: 'café bola 25',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 20.0,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2025-01-09T09:00:00.000',
    detalles: 'café bola 33kg',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 33.0,
        precioUnitarioCompra: 20.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Vicente',
    fecha: '2025-01-10T09:00:00.000',
    detalles: 'le preste 50000 a vicente',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Prestamo',
        cantidad: 1.0,
        precioUnitarioCompra: 50000.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2025-01-18T09:00:00.000',
    detalles: 'Cafe cordoba',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 5.73,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2025-01-20T09:00:00.000',
    detalles: 'café bola 37',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 37.0,
        precioUnitarioCompra: 20.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2025-01-22T09:00:00.000',
    detalles: 'café bola 15',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 15.0,
        precioUnitarioCompra: 20.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Llamas',
    fecha: '2025-01-24T09:00:00.000',
    detalles: 'café bola llamas 47kg a 25',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 47.0,
        precioUnitarioCompra: 24.47,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Miliano',
    fecha: '2025-01-26T09:00:00.000',
    detalles: '80 kilos café milio a 100',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 80.0,
        precioUnitarioCompra: 100.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Gerardo',
    fecha: '2025-01-28T09:00:00.000',
    detalles: 'café de Gerardo 12.5 kilos',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 13.0,
        precioUnitarioCompra: 20.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2025-01-31T09:00:00.000',
    detalles: 'Cafe Cordova 10 bolsas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 5.73,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2025-01-31T09:00:00.000',
    detalles: 'deuda de la ferreteria',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Merma',
        cantidad: 1.0,
        precioUnitarioCompra: 2600.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2025-02-04T09:00:00.000',
    detalles: 'pago trabajadores',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Salario',
        cantidad: 4.0,
        precioUnitarioCompra: 1125.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2025-02-04T09:00:00.000',
    detalles: 'Botes de plástico y otra cosilla mía xd',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Trabajo/partes/No Merma',
        cantidad: 2.0,
        precioUnitarioCompra: 1600.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Gas',
    fecha: '2025-02-04T09:00:00.000',
    detalles: 'Refill del tanque de gas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Gas',
        cantidad: 1.0,
        precioUnitarioCompra: 600.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2025-02-06T09:00:00.000',
    detalles: 'Cargador de báscula del cafe',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Trabajo/partes/No Merma',
        cantidad: 1.0,
        precioUnitarioCompra: 290.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2025-02-06T09:00:00.000',
    detalles: 'Bolsas para sembrar cafe',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Trabajo/partes/No Merma',
        cantidad: 1.0,
        precioUnitarioCompra: 120.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2025-02-06T09:00:00.000',
    detalles: 'Café verde 18Kg',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 18.0,
        precioUnitarioCompra: 27.78,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Llamas',
    fecha: '2025-02-06T09:00:00.000',
    detalles: 'Limpiada de café 27kg salieron de 150kg bola',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Trabajo/partes/No Merma',
        cantidad: 1.0,
        precioUnitarioCompra: 500.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Nando',
    fecha: '2025-02-07T09:00:00.000',
    detalles: '56kg de café verde',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 56.0,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2025-02-08T09:00:00.000',
    detalles: 'No se cuánto fue',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Merma',
        cantidad: 1.0,
        precioUnitarioCompra: 600.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Miliano',
    fecha: '2025-02-08T09:00:00.000',
    detalles: '10 kilos que compre a milio',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 10.0,
        precioUnitarioCompra: 110.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Llamas',
    fecha: '2025-02-09T09:00:00.000',
    detalles: '73kg de llamas a 25',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 73.0,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2025-02-10T09:00:00.000',
    detalles: '38kg bola',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 38.0,
        precioUnitarioCompra: 20.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2025-02-10T09:00:00.000',
    detalles: '13kg de bola',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 13.0,
        precioUnitarioCompra: 20.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2025-02-12T09:00:00.000',
    detalles: '17kg de un viejo 20',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 17.0,
        precioUnitarioCompra: 20.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Nando',
    fecha: '2025-02-13T09:00:00.000',
    detalles: 'Limpieza de los 124kg de bola fresca',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Trabajo/partes/No Merma',
        cantidad: 1.0,
        precioUnitarioCompra: 350.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2025-02-15T09:00:00.000',
    detalles: '10 bolsas de cafe cordoba',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 5.73,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Vicente',
    fecha: '2025-02-15T09:00:00.000',
    detalles: 'Cafe que compro vicente',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 32.0,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Nando',
    fecha: '2025-02-21T09:00:00.000',
    detalles: 'limpieza de un café random',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Trabajo/partes/No Merma',
        cantidad: 1.0,
        precioUnitarioCompra: 150.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Nando',
    fecha: '2025-02-24T09:00:00.000',
    detalles: '65kg comprados a Nando',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 65.0,
        precioUnitarioCompra: 120.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Tecnologia de empaques flexibles',
    fecha: '2025-02-25T09:00:00.000',
    detalles: '1000 bolsas de café',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Bolsas',
        cantidad: 1.0,
        precioUnitarioCompra: 7.54,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Vicente',
    fecha: '2025-02-26T09:00:00.000',
    detalles: 'Café bola que compró Vicente',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 25.0,
        precioUnitarioCompra: 20.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2025-03-01T09:00:00.000',
    detalles: 'pago a trabajadores',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Salario',
        cantidad: 4.0,
        precioUnitarioCompra: 1125.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Miliano',
    fecha: '2025-03-02T09:00:00.000',
    detalles: 'Café comprado a milio',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 140.0,
        precioUnitarioCompra: 119.43,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2025-03-02T09:00:00.000',
    detalles: 'café de failo',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 18.0,
        precioUnitarioCompra: 20.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2025-03-07T09:00:00.000',
    detalles: '27 kilos de lulis',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 27.0,
        precioUnitarioCompra: 20.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2025-03-09T09:00:00.000',
    detalles: '5000 pesos que se le prestaron al pendejo de Pancho y nunca va a regresar',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Prestamo',
        cantidad: 1.0,
        precioUnitarioCompra: 5000.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Nando',
    fecha: '2025-03-10T09:00:00.000',
    detalles: 'al muerto de hambre de Nando 51 kilos a 120',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 51.0,
        precioUnitarioCompra: 120.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2025-03-10T09:00:00.000',
    detalles: 'comprando de no sé quién 13 kilos',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 13.0,
        precioUnitarioCompra: 115.38,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Nando',
    fecha: '2025-03-14T09:00:00.000',
    detalles: 'Comprar 44 kilos de cafe al pendejo de fernando',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 44.0,
        precioUnitarioCompra: 120.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2025-03-16T09:00:00.000',
    detalles: '10 bolsas de cafe cordoba',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 6.93,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Miliano',
    fecha: '2025-03-18T09:00:00.000',
    detalles: '26 kilos que le compre a milio',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 26.0,
        precioUnitarioCompra: 110.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2025-03-19T09:00:00.000',
    detalles: 'Viaticos de gasolina',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Trabajo/partes/No Merma',
        cantidad: 1.0,
        precioUnitarioCompra: 200.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Nando',
    fecha: '2025-03-21T09:00:00.000',
    detalles: 'Café pendejo Nando 57kg 120',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 57.0,
        precioUnitarioCompra: 120.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Nando',
    fecha: '2025-03-25T09:00:00.000',
    detalles: 'limpieza del pendejenando',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Trabajo/partes/No Merma',
        cantidad: 1.0,
        precioUnitarioCompra: 820.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Miliano',
    fecha: '2025-03-25T09:00:00.000',
    detalles: '51 kg que le compre a milio',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 51.0,
        precioUnitarioCompra: 115.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Ramiro',
    fecha: '2025-03-25T09:00:00.000',
    detalles: '41 kilos de cafe a ramiro (sepa la verga quien)',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 41.0,
        precioUnitarioCompra: 114.44,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2025-04-01T09:00:00.000',
    detalles: 'pago trabajadores (nomás yo y mi ama)',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Salario',
        cantidad: 2.0,
        precioUnitarioCompra: 1250.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2025-04-02T09:00:00.000',
    detalles: 'Biaticos gasolina',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Trabajo/partes/No Merma',
        cantidad: 1.0,
        precioUnitarioCompra: 100.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2025-04-05T09:00:00.000',
    detalles: '14 Kg de café en bola',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 14.0,
        precioUnitarioCompra: 20.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2025-04-10T09:00:00.000',
    detalles: 'café que compró franelas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 50.0,
        precioUnitarioCompra: 20.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2025-04-10T09:00:00.000',
    detalles: 'gasolina del café a Autlán',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Trabajo/partes/No Merma',
        cantidad: 1.0,
        precioUnitarioCompra: 200.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2025-04-12T09:00:00.000',
    detalles: 'café cordoba 10 bolsas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 6.93,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Adrian',
    fecha: '2025-04-12T09:00:00.000',
    detalles: '156kg del muchacho',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 156.0,
        precioUnitarioCompra: 120.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Nando',
    fecha: '2025-04-14T09:00:00.000',
    detalles: '34kg al pendejonando',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 34.0,
        precioUnitarioCompra: 120.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'MercadoLibre',
    fecha: '2025-04-13T09:00:00.000',
    detalles: 'Molino cafe',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Maquinaria',
        cantidad: 1.0,
        precioUnitarioCompra: 10150.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2025-04-23T09:00:00.000',
    detalles: 'gasolina Tamazula',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Trabajo/partes/No Merma',
        cantidad: 1.0,
        precioUnitarioCompra: 150.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2025-04-24T09:00:00.000',
    detalles: 'le debo a failo 1100',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Merma',
        cantidad: 1.0,
        precioUnitarioCompra: 1100.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Vicente',
    fecha: '2025-04-24T09:00:00.000',
    detalles: 'Se le debe a Vicente',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Merma',
        cantidad: 1.0,
        precioUnitarioCompra: 800.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2025-04-28T09:00:00.000',
    detalles: 'pago a emanuelito por ayudarme a no hacer nada',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Salario',
        cantidad: 1.0,
        precioUnitarioCompra: 1500.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Bolas Zacoalco',
    fecha: '2025-04-29T09:00:00.000',
    detalles: 'Molino cosas electricas y garbanzo',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Trabajo/partes/No Merma',
        cantidad: 100.0,
        precioUnitarioCompra: 46.4,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2025-04-29T09:00:00.000',
    detalles: '35 kilos de no se que senora',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 35.0,
        precioUnitarioCompra: 120.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2025-04-30T09:00:00.000',
    detalles: '8 kilos de café cereza',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 8.0,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2025-05-03T09:00:00.000',
    detalles: 'Pago trabajadores',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Salario',
        cantidad: 4.0,
        precioUnitarioCompra: 1000.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Vicente',
    fecha: '2025-05-05T09:00:00.000',
    detalles: 'Se le presto 30000 a Vicente',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Prestamo',
        cantidad: 1.0,
        precioUnitarioCompra: 30000.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Gas',
    fecha: '2025-05-06T09:00:00.000',
    detalles: 'refill tanque',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Gas',
        cantidad: 1.0,
        precioUnitarioCompra: 605.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2025-05-10T09:00:00.000',
    detalles: 'café cordoba 10 bolsas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 6.93,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Vicente',
    fecha: '2025-05-19T09:00:00.000',
    detalles: 'Cafe que compro Vicente',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 10.0,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Nando',
    fecha: '2025-05-19T09:00:00.000',
    detalles: '7 Kilos a basuras nando',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 7.0,
        precioUnitarioCompra: 120.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Tecnologia de empaques flexibles',
    fecha: '2025-05-20T09:00:00.000',
    detalles: '900 bolsas cafe',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Bolsas',
        cantidad: 900.0,
        precioUnitarioCompra: 7.41,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Miliano',
    fecha: '2025-05-21T09:00:00.000',
    detalles: 'café feo de milio, 60 kilos',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 60.0,
        precioUnitarioCompra: 85.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2025-05-24T09:00:00.000',
    detalles: 'café cordoba 10 bolsas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 6.93,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Adrian',
    fecha: '2025-05-25T09:00:00.000',
    detalles: '42kg al muchacho de no sé dónde',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 42.0,
        precioUnitarioCompra: 120.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2025-06-02T09:00:00.000',
    detalles: 'Pago trabajadores',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Salario',
        cantidad: 4.0,
        precioUnitarioCompra: 1000.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2025-06-02T09:00:00.000',
    detalles: 'chapa para la cochera',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Trabajo/partes/No Merma',
        cantidad: 1.0,
        precioUnitarioCompra: 280.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2025-06-05T09:00:00.000',
    detalles: '180 etiquetas del cafe',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Etiquetas',
        cantidad: 180.0,
        precioUnitarioCompra: 4.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2025-06-07T09:00:00.000',
    detalles: 'Café cordoba 10 bolsas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 6.93,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'MercadoLibre',
    fecha: '2025-06-07T09:00:00.000',
    detalles: 'Molino nuevo, este si funciono',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Maquinaria',
        cantidad: 1.0,
        precioUnitarioCompra: 6500.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Etiquetas Sayula',
    fecha: '2025-06-17T09:00:00.000',
    detalles: 'Etiquetas de Sayula',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Etiquetas',
        cantidad: 100.0,
        precioUnitarioCompra: 3.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2025-06-21T09:00:00.000',
    detalles: 'Café cordoba 10 bolsas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 6.93,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Nando',
    fecha: '2025-06-21T09:00:00.000',
    detalles: 'Café de basuras nando',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 35.0,
        precioUnitarioCompra: 125.71,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2025-07-02T09:00:00.000',
    detalles: 'Pago trabajadores',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Salario',
        cantidad: 5.0,
        precioUnitarioCompra: 1200.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Cartero',
    fecha: '2025-07-04T09:00:00.000',
    detalles: 'Cartero 33 kilos a 150',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 33.0,
        precioUnitarioCompra: 151.5,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Etiquetas Sayula',
    fecha: '2025-07-05T09:00:00.000',
    detalles: 'Etiquetas de Sayula',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Etiquetas',
        cantidad: 100.0,
        precioUnitarioCompra: 3.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2025-07-05T09:00:00.000',
    detalles: 'Café cordoba 10 bolsas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 6.93,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Gas',
    fecha: '2025-07-12T09:00:00.000',
    detalles: 'Refil tanque chico gas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Gas',
        cantidad: 1.0,
        precioUnitarioCompra: 150.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Gas',
    fecha: '2025-07-12T09:00:00.000',
    detalles: 'Refil tanque grande',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Gas',
        cantidad: 1.0,
        precioUnitarioCompra: 600.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2025-07-18T09:00:00.000',
    detalles: 'Se les presto 10000 a los jefes para la cosa del campamento',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Prestamo',
        cantidad: 1.0,
        precioUnitarioCompra: 10000.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Tecnologia de empaques flexibles',
    fecha: '2025-07-19T09:00:00.000',
    detalles: 'Bolsas de cafe 600 de cuarto, 300 de medio y 100 de kilo',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Bolsas',
        cantidad: 1.0,
        precioUnitarioCompra: 7.84,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2025-07-22T09:00:00.000',
    detalles: 'Café cordoba 10 bolsas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 6.93,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2025-07-23T09:00:00.000',
    detalles: '75 kilos de bola a 30 pesos',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Bolita',
        cantidad: 75.0,
        precioUnitarioCompra: 30.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2025-07-26T09:00:00.000',
    detalles: 'Herramientas de cafe 70',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Trabajo/partes/No Merma',
        cantidad: 1.0,
        precioUnitarioCompra: 70.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Nando',
    fecha: '2025-08-02T09:00:00.000',
    detalles: 'Se le volvió a comprar a pendejonando café a 115',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 25.0,
        precioUnitarioCompra: 115.2,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2025-08-02T09:00:00.000',
    detalles: 'pago a trabajadores',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Salario',
        cantidad: 5.0,
        precioUnitarioCompra: 1200.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2025-08-02T09:00:00.000',
    detalles: 'Café cordova',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 6.93,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Etiquetas Sayula',
    fecha: '2025-08-05T09:00:00.000',
    detalles: 'Etiquetas de Sayula',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Etiquetas',
        cantidad: 100.0,
        precioUnitarioCompra: 3.5,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2025-08-23T09:00:00.000',
    detalles: 'café cordova 10 bolsas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 6.93,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2025-09-01T09:00:00.000',
    detalles: 'Pago trabajadores',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Salario',
        cantidad: 5.0,
        precioUnitarioCompra: 1000.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2025-09-06T09:00:00.000',
    detalles: 'café cordova 10 bolsas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 6.93,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Gas',
    fecha: '2025-09-12T09:00:00.000',
    detalles: 'Refill tanque gas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Gas',
        cantidad: 1.0,
        precioUnitarioCompra: 580.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Etiquetas Sayula',
    fecha: '2025-09-18T09:00:00.000',
    detalles: '50 plantillas de etiquetas de café de Sayula 42 cada una, Nunca decir que me urgen, putos hambriados',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Etiquetas',
        cantidad: 1.0,
        precioUnitarioCompra: 2.1,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2025-09-20T09:00:00.000',
    detalles: 'Café Cordova 10 bolsas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 6.93,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Tecnologia de empaques flexibles',
    fecha: '2025-09-27T09:00:00.000',
    detalles: '800 bolsas ruperto 400 medio 400 cuarto (6176 y yo me clave el cambio)',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Bolsas',
        cantidad: 800.0,
        precioUnitarioCompra: 8.13,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2025-10-02T09:00:00.000',
    detalles: 'Pago de trabajadores',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Salario',
        cantidad: 4.0,
        precioUnitarioCompra: 1000.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2025-10-04T09:00:00.000',
    detalles: 'Café Cordova 10 bolsas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 6.93,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2025-10-17T09:00:00.000',
    detalles: 'mesa para el festival de la tostada',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Trabajo/partes/No Merma',
        cantidad: 1.0,
        precioUnitarioCompra: 1300.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2025-10-04T09:00:00.000',
    detalles: 'Café Cordova 10 bolsas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 6.93,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2025-11-01T09:00:00.000',
    detalles: 'café Córdoba 10 bolsas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 6.93,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2025-11-01T09:00:00.000',
    detalles: 'Pago trabajadores',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Salario',
        cantidad: 5.0,
        precioUnitarioCompra: 1000.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Bolas Zacoalco',
    fecha: '2025-11-12T09:00:00.000',
    detalles: 'bolita 100 KG',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Bolita',
        cantidad: 100.0,
        precioUnitarioCompra: 30.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2025-11-12T09:00:00.000',
    detalles: 'Regadera Failo',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Maquinaria',
        cantidad: 1.0,
        precioUnitarioCompra: 200.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2025-11-14T09:00:00.000',
    detalles: 'Suelto para la feria de la tostada',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Prestamo',
        cantidad: 1.0,
        precioUnitarioCompra: 1500.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2025-11-15T09:00:00.000',
    detalles: 'Suelto para la feria de la tostada',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Prestamo',
        cantidad: 1.0,
        precioUnitarioCompra: 400.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2025-11-17T09:00:00.000',
    detalles: 'una bolsa Córdoba',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 60.0,
        precioUnitarioCompra: 7.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2025-11-17T09:00:00.000',
    detalles: 'gasolina para Manuel',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Salario',
        cantidad: 1.0,
        precioUnitarioCompra: 300.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2025-11-17T09:00:00.000',
    detalles: 'Lonas Willy',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Trabajo/partes/No Merma',
        cantidad: 1.0,
        precioUnitarioCompra: 300.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2025-11-17T09:00:00.000',
    detalles: 'Dinero para mí ama',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Salario',
        cantidad: 1.0,
        precioUnitarioCompra: 1000.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Gas',
    fecha: '2025-11-18T09:00:00.000',
    detalles: 'refill tanque gas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Gas',
        cantidad: 1.0,
        precioUnitarioCompra: 600.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Plasticos Mexico',
    fecha: '2025-11-20T09:00:00.000',
    detalles: 'Bolsas al nuevo proveedor 1000',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Bolsas',
        cantidad: 1.0,
        precioUnitarioCompra: 5.46,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2025-11-25T09:00:00.000',
    detalles: 'cordoba 10 bolsas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 6.93,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Etiquetas Sayula',
    fecha: '2025-11-27T09:00:00.000',
    detalles: 'etiquetas Sayula 50 laminas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Etiquetas',
        cantidad: 1.0,
        precioUnitarioCompra: 1.3,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2025-11-29T09:00:00.000',
    detalles: 'cordoba 10 bolsas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 6.93,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2025-11-01T09:00:00.000',
    detalles: '20mil del terreno primer pago',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Merma',
        cantidad: 1.0,
        precioUnitarioCompra: 20000.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2025-12-03T09:00:00.000',
    detalles: 'Pago trabajadores',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Salario',
        cantidad: 5.0,
        precioUnitarioCompra: 1000.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Llamas',
    fecha: '2025-12-06T09:00:00.000',
    detalles: 'café de llamas 11.6k',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 12.0,
        precioUnitarioCompra: 120.69,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Vicente',
    fecha: '2025-12-09T09:00:00.000',
    detalles: 'café bola que compro Vicente',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 5.0,
        precioUnitarioCompra: 20.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Vicente',
    fecha: '2025-12-13T09:00:00.000',
    detalles: 'café bola que compro Vicente',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 6.0,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2025-12-13T09:00:00.000',
    detalles: 'cordoba 10 bolsas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 6.93,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Padre Don Cegas',
    fecha: '2025-12-13T09:00:00.000',
    detalles: 'café que compro el padre',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 1.0,
        precioUnitarioCompra: 150.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2025-12-13T09:00:00.000',
    detalles: '7 kilos de café en cereza comprado a lulis',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 7.0,
        precioUnitarioCompra: 20.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2025-12-15T09:00:00.000',
    detalles: 'aguinaldo',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Salario',
        cantidad: 4.0,
        precioUnitarioCompra: 1000.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'MercadoLibre',
    fecha: '2025-12-15T09:00:00.000',
    detalles: 'Despulpadora',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Maquinaria',
        cantidad: 1.0,
        precioUnitarioCompra: 8000.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Mamona cafecito',
    fecha: '2025-12-17T09:00:00.000',
    detalles: 'café en cereza a la mamona del cafecito a 25 el kilo fueron 8k',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 8.0,
        precioUnitarioCompra: 25.75,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Javier Ochoa',
    fecha: '2025-12-20T09:00:00.000',
    detalles: 'café cereza a Javier Ochoa 31 kilos',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 31.0,
        precioUnitarioCompra: 25.16,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Vicente',
    fecha: '2025-12-20T09:00:00.000',
    detalles: 'café que compro Vicente 200 pesos',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 2.0,
        precioUnitarioCompra: 100.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2025-12-25T09:00:00.000',
    detalles: 'Dinero a manuelito por ayudar',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Salario',
        cantidad: 1.0,
        precioUnitarioCompra: 1000.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2025-12-23T09:00:00.000',
    detalles: 'Café en cereza que me compré a un señor',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 9.0,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Vicente',
    fecha: '2025-12-25T09:00:00.000',
    detalles: 'café en cereza que se le debe a Vicente (no se cuánto es)',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 40.0,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2025-12-27T09:00:00.000',
    detalles: 'café Córdoba 10 bolsas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 6.93,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Gas',
    fecha: '2025-12-29T09:00:00.000',
    detalles: 'refill tanque gas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Gas',
        cantidad: 1.0,
        precioUnitarioCompra: 590.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Vicente',
    fecha: '2025-12-30T09:00:00.000',
    detalles: 'Caffe en bola que se le compro a vicente',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 12.0,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Mamona cafecito',
    fecha: '2025-12-30T09:00:00.000',
    detalles: 'Cafe en bola que se le compro a la nora de la cafeteria y 9 kilos a 25 pesos',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 9.0,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2025-12-31T09:00:00.000',
    detalles: 'café bola que le compré a un señor 34.4kg a 25',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 34.0,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2026-01-02T09:00:00.000',
    detalles: 'pago trabajadores (aumento)',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Salario',
        cantidad: 4.0,
        precioUnitarioCompra: 1750.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Hermano de milio',
    fecha: '2026-01-05T09:00:00.000',
    detalles: 'cafe culero del hermano de milio 27 kilos',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 27.0,
        precioUnitarioCompra: 22.22,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Vicente',
    fecha: '2026-01-09T09:00:00.000',
    detalles: 'café que le pagué a Vicente',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 80.0,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2026-01-09T09:00:00.000',
    detalles: 'café de magdalena, Juan y mercedes',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 65.0,
        precioUnitarioCompra: 25.08,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Miliano',
    fecha: '2026-01-09T09:00:00.000',
    detalles: 'Café que se le compro a milio 25 kilos',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 25.0,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2026-01-11T09:00:00.000',
    detalles: 'Cafe Cordova 10 bolsas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 6.93,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Vicente',
    fecha: '2026-01-09T09:00:00.000',
    detalles: '50000 que se le prestó a Vicente por las fiestas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Prestamo',
        cantidad: 1.0,
        precioUnitarioCompra: 50000.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2026-01-11T09:00:00.000',
    detalles: 'Café que se le compro al señor de la troca 14 kilos',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 14.0,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Plasticos Mexico',
    fecha: '2026-01-02T09:00:00.000',
    detalles: 'Bolsas clifton packaging 1000 (800 de medio, 200 de cuarto)',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Bolsas',
        cantidad: 1.0,
        precioUnitarioCompra: 5.85,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2026-01-12T09:00:00.000',
    detalles: 'café en bola comprado (kilos indeterminados)',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 130.0,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fanta',
    fecha: '2026-01-12T09:00:00.000',
    detalles: 'Café seco comprado 5 kilos al fanta',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 5.0,
        precioUnitarioCompra: 120.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2026-01-12T09:00:00.000',
    detalles: 'Pago a Manuelito del niño jesús por ayudar al cafe',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Salario',
        cantidad: 1.0,
        precioUnitarioCompra: 3000.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Mercedes',
    fecha: '2026-01-13T09:00:00.000',
    detalles: '12 kilos de café cereza de la señora Mercedes',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 12.0,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Senor troca',
    fecha: '2026-01-13T09:00:00.000',
    detalles: '1.400 kg de café cereza del señor de la troca',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 1.0,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2026-01-13T09:00:00.000',
    detalles: '3 bolsas de café Córdoba',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 2.08,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Cunado de milio',
    fecha: '2026-01-16T09:00:00.000',
    detalles: '61 kilos bola a 23 a cuñado de milio',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 61.0,
        precioUnitarioCompra: 22.95,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Vicente',
    fecha: '2026-01-16T09:00:00.000',
    detalles: 'No tengo ni idea de cuánto compro Vicente, pero en total son',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 200.0,
        precioUnitarioCompra: 22.3,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2026-01-16T09:00:00.000',
    detalles: '31 kilos en bola roja a 25',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 31.0,
        precioUnitarioCompra: 25.16,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2026-01-17T09:00:00.000',
    detalles: '4.5 kilos a un señor de café verde',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 5.0,
        precioUnitarioCompra: 117.78,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2026-01-18T09:00:00.000',
    detalles: '13 kilos bola roja a 25',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 13.0,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2026-01-18T09:00:00.000',
    detalles: '5 en bola y 2.4 en verde',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 7.0,
        precioUnitarioCompra: 57.14,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Hermano de milio',
    fecha: '2026-01-21T09:00:00.000',
    detalles: '22 kilos al hermano de milio a 24',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 22.0,
        precioUnitarioCompra: 24.09,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'MercadoLibre',
    fecha: '2026-01-21T09:00:00.000',
    detalles: 'Caja de plastico',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Trabajo/partes/No Merma',
        cantidad: 1.0,
        precioUnitarioCompra: 350.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Cunado de milio',
    fecha: '2026-01-22T09:00:00.000',
    detalles: '63 kilos en bola del cuñado de milio',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 63.0,
        precioUnitarioCompra: 25.08,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Vicente',
    fecha: '2026-01-24T09:00:00.000',
    detalles: '850 de como 33 kilos de café en bola',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 33.0,
        precioUnitarioCompra: 25.76,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2026-01-27T09:00:00.000',
    detalles: '2 cajas de Córdoba',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 1.2,
        precioUnitarioCompra: 6.93,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Cunado de milio',
    fecha: '2026-01-27T09:00:00.000',
    detalles: 'cafe en bola del cuñado de milio  41 kilos',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 41.0,
        precioUnitarioCompra: 23.9,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Miliano',
    fecha: '2026-01-27T09:00:00.000',
    detalles: '31 kilos café bola de milio',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 31.0,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2026-01-27T09:00:00.000',
    detalles: '32 kilos de café en grano verde a 150',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 32.0,
        precioUnitarioCompra: 150.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2026-01-27T09:00:00.000',
    detalles: '37 kilos de un señor a 23',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 37.0,
        precioUnitarioCompra: 22.97,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Vicente',
    fecha: '2026-01-28T09:00:00.000',
    detalles: '95 kilos de cafe en bola que compro Vicente',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 95.0,
        precioUnitarioCompra: 22.16,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2026-01-30T09:00:00.000',
    detalles: '25 kilos en verde a 160',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 25.0,
        precioUnitarioCompra: 160.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Mercedes',
    fecha: '2026-02-01T09:00:00.000',
    detalles: '17 kilos de café en cereza a 25 de mercedes',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 17.0,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2026-02-02T09:00:00.000',
    detalles: 'cafe verde en grano 13 kilos a 120',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 13.0,
        precioUnitarioCompra: 120.46,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Bolas Zacoalco',
    fecha: '2026-02-02T09:00:00.000',
    detalles: '62 kilos de café en bola a 23',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 62.0,
        precioUnitarioCompra: 23.13,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Bolas Zacoalco',
    fecha: '2026-02-02T09:00:00.000',
    detalles: '58 kilos en bola a 23',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 58.0,
        precioUnitarioCompra: 22.41,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2026-02-03T09:00:00.000',
    detalles: 'pago trabajadores',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Salario',
        cantidad: 4.0,
        precioUnitarioCompra: 1125.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Miliano',
    fecha: '2026-02-03T09:00:00.000',
    detalles: 'cafe en bola de milio 18 kilos a 25',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 18.0,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2026-02-04T09:00:00.000',
    detalles: '530 pesos de 21 kilos de cafe en bola a no se que senor',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 21.0,
        precioUnitarioCompra: 25.24,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fanta',
    fecha: '2026-02-03T09:00:00.000',
    detalles: '27.5 kilos de cafe en grano del fanta',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 28.0,
        precioUnitarioCompra: 140.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Etiquetas Sayula',
    fecha: '2026-02-07T09:00:00.000',
    detalles: '50 etiquetas del cafe de sayula',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Etiquetas',
        cantidad: 1.0,
        precioUnitarioCompra: 1.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Peter',
    fecha: '2026-02-05T09:00:00.000',
    detalles: '62 kilos de café en bola a peter',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 62.0,
        precioUnitarioCompra: 25.81,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2026-02-05T09:00:00.000',
    detalles: '239 kilos de unos señores de tepec a 24 pesos',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 239.0,
        precioUnitarioCompra: 24.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Peter',
    fecha: '2026-02-06T09:00:00.000',
    detalles: '9 kilos de café a Piter a 25',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 9.0,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'MercadoLibre',
    fecha: '2026-02-06T09:00:00.000',
    detalles: 'lona para el café despulado',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Trabajo/partes/No Merma',
        cantidad: 1.0,
        precioUnitarioCompra: 160.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Vicente',
    fecha: '2026-02-06T09:00:00.000',
    detalles: '108 kilos de café que compro Vicente a 23',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 108.0,
        precioUnitarioCompra: 23.15,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Senor Gabanzo',
    fecha: '2026-02-06T09:00:00.000',
    detalles: 'anticipo del garbanzo 1 tonelada a 23',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Bolita',
        cantidad: 500.0,
        precioUnitarioCompra: 20.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2026-02-07T09:00:00.000',
    detalles: '10 bolsas de café Córdoba',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 6.93,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Cunado de milio',
    fecha: '2026-02-07T09:00:00.000',
    detalles: '35 kilos a 20 del cuñado de milio',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 35.0,
        precioUnitarioCompra: 20.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Cunado de milio',
    fecha: '2026-02-07T09:00:00.000',
    detalles: '30 kilos a 23 del cuñado de milio',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 30.0,
        precioUnitarioCompra: 23.33,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Cunado de milio',
    fecha: '2026-02-07T09:00:00.000',
    detalles: '23 kilos a 23 del cuñado de milio',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 23.0,
        precioUnitarioCompra: 23.04,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fanta',
    fecha: '2026-02-07T09:00:00.000',
    detalles: '9 kilos de café verde (oro) a 140 para fanta',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 9.0,
        precioUnitarioCompra: 138.89,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Senor Gabanzo',
    fecha: '2026-02-08T09:00:00.000',
    detalles: 'resto del garbanzo de 1 tonelada a 23',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Bolita',
        cantidad: 500.0,
        precioUnitarioCompra: 26.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Senor Gabanzo',
    fecha: '2026-02-08T09:00:00.000',
    detalles: '250 kilos extra que se compró  de garbanzo',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Bolita',
        cantidad: 250.0,
        precioUnitarioCompra: 22.8,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'MercadoLibre',
    fecha: '2026-02-10T09:00:00.000',
    detalles: 'contenedores para café 4',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Trabajo/partes/No Merma',
        cantidad: 4.0,
        precioUnitarioCompra: 325.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Etiquetas Sayula',
    fecha: '2026-02-10T09:00:00.000',
    detalles: 'Resto de las etiquetas, 300. Fueron en total 1300 por 50 etiquetas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Etiquetas',
        cantidad: 300.0,
        precioUnitarioCompra: 1.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2026-02-10T09:00:00.000',
    detalles: 'Gasolina para ir por el garbanzo',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Merma',
        cantidad: 1.0,
        precioUnitarioCompra: 500.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Cristian Tepec',
    fecha: '2026-02-10T09:00:00.000',
    detalles: 'cafe en bola a Cristian de tepec 182 kilos a 25 pesos',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 182.0,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2026-02-11T09:00:00.000',
    detalles: '60 kilos a 22 a un señor de camioneta café ford chocada del lado izquierdo en los faros',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 60.0,
        precioUnitarioCompra: 22.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Peter',
    fecha: '2026-02-11T09:00:00.000',
    detalles: '68.5 kilos al pendejo de Piter a 26 por el pendejo de mi papa',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 69.0,
        precioUnitarioCompra: 25.99,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Peter',
    fecha: '2026-02-12T09:00:00.000',
    detalles: '27 kilos al pendejo de Piter a 25',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 27.0,
        precioUnitarioCompra: 22.22,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2026-02-12T09:00:00.000',
    detalles: 'Cosas para el despulpador electrico',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Trabajo/partes/No Merma',
        cantidad: 1.0,
        precioUnitarioCompra: 700.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2026-02-12T09:00:00.000',
    detalles: 'motor y cosas para armar',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Trabajo/partes/No Merma',
        cantidad: 1.0,
        precioUnitarioCompra: 2000.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Cunado de milio',
    fecha: '2026-02-12T09:00:00.000',
    detalles: 'Cafe del cunado de milio a 23 fuero 105',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 105.0,
        precioUnitarioCompra: 22.86,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Cristian Tepec',
    fecha: '2026-02-12T09:00:00.000',
    detalles: 'Cafe de cristian, 98 a 25',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 98.0,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Mercedes',
    fecha: '2026-02-13T09:00:00.000',
    detalles: 'Mercedes 18 kilos a 25',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 18.0,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2026-02-13T09:00:00.000',
    detalles: 'la otra señora, 23 kilos a 25 y medio de pergamino a 80',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 23.0,
        precioUnitarioCompra: 26.74,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Peter',
    fecha: '2026-02-14T09:00:00.000',
    detalles: 'Piter 33 kilos a 26 por llorón',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 30.0,
        precioUnitarioCompra: 26.67,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Vicente',
    fecha: '2026-02-14T09:00:00.000',
    detalles: '3000 pesos en kilos de café, kilos y precio de compra desconocido',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 140.0,
        precioUnitarioCompra: 21.43,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fanta',
    fecha: '2026-02-14T09:00:00.000',
    detalles: '7.93 kilos de café a fanta a 140 pesos',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 8.0,
        precioUnitarioCompra: 139.97,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Cristian Tepec',
    fecha: '2026-02-17T09:00:00.000',
    detalles: '123 kilos de café bola a 25 de Cristian tepec',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 123.0,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Miliano',
    fecha: '2026-02-18T09:00:00.000',
    detalles: '40 kilos de cafe bola a 25 de Milio',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 40.0,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Adrian',
    fecha: '2026-02-19T09:00:00.000',
    detalles: '137 kilos de café oro de Adrián a 140',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 137.0,
        precioUnitarioCompra: 140.15,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2026-02-21T09:00:00.000',
    detalles: '10 bolsas de Córdoba (subió el precio)',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 8.2,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Cunado de milio',
    fecha: '2026-02-21T09:00:00.000',
    detalles: '33 kilos de café al cuñado de milio a 25',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 33.0,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fanta',
    fecha: '2026-02-21T09:00:00.000',
    detalles: '5 kilos a fanta',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 5.0,
        precioUnitarioCompra: 140.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Cunado de milio',
    fecha: '2026-02-24T09:00:00.000',
    detalles: '41 kilos al cunado de milio a 25',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 41.0,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2026-02-25T09:00:00.000',
    detalles: 'cafe que se le compro a la vecina Lupe',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 16.0,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2026-02-25T09:00:00.000',
    detalles: '14 kilos de café en grano verde a un muchacho a 140 el kilo',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 14.0,
        precioUnitarioCompra: 140.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2026-02-27T09:00:00.000',
    detalles: '52 kilos de café en bola a 23 de un señor chaparro de tepc',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 52.0,
        precioUnitarioCompra: 23.08,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Gas',
    fecha: '2026-02-28T09:00:00.000',
    detalles: 'refill tanque de gas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Gas',
        cantidad: 1.0,
        precioUnitarioCompra: 560.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fanta',
    fecha: '2026-02-28T09:00:00.000',
    detalles: '6 kilos de cafe verde a fanta a 140',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 6.0,
        precioUnitarioCompra: 140.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Cunado de milio',
    fecha: '2026-03-02T09:00:00.000',
    detalles: '62 kilos de café bola al cuñado de milio',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 62.0,
        precioUnitarioCompra: 24.19,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Vicente',
    fecha: '2026-03-02T09:00:00.000',
    detalles: '1100 pesos de café que compro Vicente',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 50.0,
        precioUnitarioCompra: 22.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Mercedes',
    fecha: '2026-03-03T09:00:00.000',
    detalles: '7 kilos de cafe en bola para mercedes 25',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 7.0,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Mercedes',
    fecha: '2026-03-03T09:00:00.000',
    detalles: 'Kilo y medio de nuez de mercedes a 300',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 2.0,
        precioUnitarioCompra: 300.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2026-03-07T09:00:00.000',
    detalles: '10 bolsas de Córdoba',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 8.2,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fanta',
    fecha: '2026-03-07T09:00:00.000',
    detalles: '4 kilos comprados a fanta a 140',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 4.0,
        precioUnitarioCompra: 140.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Adrian',
    fecha: '2026-03-11T09:00:00.000',
    detalles: '175 kilos de cafe (verde) comprados a adrian a 140',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 175.0,
        precioUnitarioCompra: 140.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2026-03-11T09:00:00.000',
    detalles: 'Pago trabajadores',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Salario',
        cantidad: 4.0,
        precioUnitarioCompra: 1125.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fanta',
    fecha: '2026-03-14T09:00:00.000',
    detalles: '5.8 kilos de café verde grano a fanta a 140',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 6.0,
        precioUnitarioCompra: 140.17,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2026-03-07T09:00:00.000',
    detalles: '10 bolsas de Córdoba',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 8.2,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Miliano',
    fecha: '2026-03-21T09:00:00.000',
    detalles: 'Café bola a milio',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 89.0,
        precioUnitarioCompra: 24.42,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Plasticos Mexico',
    fecha: '2026-03-21T09:00:00.000',
    detalles: '1000 bolsas de cuarto',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Bolsas',
        cantidad: 1.0,
        precioUnitarioCompra: 6.31,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Cunado de milio',
    fecha: '2026-03-25T09:00:00.000',
    detalles: '70 kilos en bola a 23 del cuñado de milio',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 70.0,
        precioUnitarioCompra: 23.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fanta',
    fecha: '2026-03-26T09:00:00.000',
    detalles: '4.64 kilos de café en grano verde a fanta a 140',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 5.0,
        precioUnitarioCompra: 140.09,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Llamas',
    fecha: '2026-03-30T09:00:00.000',
    detalles: '26 kilos a llamas a 140',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 26.0,
        precioUnitarioCompra: 140.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Miliano',
    fecha: '2026-03-30T09:00:00.000',
    detalles: '15 kilos de café verde a milio a 140',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 15.0,
        precioUnitarioCompra: 140.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2026-04-07T09:00:00.000',
    detalles: '10 bolsas café Córdoba',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 8.23,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2026-04-07T09:00:00.000',
    detalles: 'Pago trabajadores',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Salario',
        cantidad: 5.0,
        precioUnitarioCompra: 1000.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Etiquetas Sayula',
    fecha: '2026-04-16T09:00:00.000',
    detalles: 'etiquetas Sayula 50 laminas primer pago',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Etiquetas',
        cantidad: 300.0,
        precioUnitarioCompra: 1.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2026-04-18T09:00:00.000',
    detalles: 'Córdoba 10 bolsas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 8.2,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Bolas Zacoalco',
    fecha: '2026-04-22T09:00:00.000',
    detalles: 'garbanzo  (deuda)',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Merma',
        cantidad: 100.0,
        precioUnitarioCompra: 28.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Etiquetas Sayula',
    fecha: '2026-04-22T09:00:00.000',
    detalles: 'Etiquetas sayula 50 laminas segundo pago',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Etiquetas',
        cantidad: 800.0,
        precioUnitarioCompra: 1.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Adrian',
    fecha: '2026-05-01T09:00:00.000',
    detalles: '128kg de cafe verde grano a adrian a 140 el kilo',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 128.0,
        precioUnitarioCompra: 140.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2026-05-05T09:00:00.000',
    detalles: 'pago a trabajadores',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Salario',
        cantidad: 4.0,
        precioUnitarioCompra: 1125.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2026-05-05T09:00:00.000',
    detalles: '10 bolsas cordoba',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 8.23,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'MercadoLibre',
    fecha: '2026-05-14T09:00:00.000',
    detalles: 'Desgranadora primer pago de 10000 faltan 2k',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Maquinaria',
        cantidad: 1.0,
        precioUnitarioCompra: 10000.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2026-05-16T09:00:00.000',
    detalles: '10 bolsas cordoba',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 8.23,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Vicente',
    fecha: '2026-05-17T09:00:00.000',
    detalles: 'Se le prestaron 10000 pesos a Vicente por las fiestas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Prestamo',
        cantidad: 1.0,
        precioUnitarioCompra: 10000.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'MercadoLibre',
    fecha: '2026-05-19T09:00:00.000',
    detalles: 'Segundo pago de la desgranadora 2348',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Maquinaria',
        cantidad: 1.0,
        precioUnitarioCompra: 2348.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Omar',
    fecha: '2026-05-23T09:00:00.000',
    detalles: 'Se le prestaron 40000 a tío omar',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Prestamo',
        cantidad: 1.0,
        precioUnitarioCompra: 40000.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2026-05-30T09:00:00.000',
    detalles: '10 bolsas cordoba',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 8.23,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Gas',
    fecha: '2026-06-05T09:00:00.000',
    detalles: 'Manguera reforzada de acero inoxidable y conectores',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Trabajo/partes/No Merma',
        cantidad: 1.0,
        precioUnitarioCompra: 400.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Gas',
    fecha: '2026-06-05T09:00:00.000',
    detalles: 'Refill tanque gas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Gas',
        cantidad: 1.0,
        precioUnitarioCompra: 600.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Plasticos Mexico',
    fecha: '2026-06-06T09:00:00.000',
    detalles: 'Bolsas de cafe 600 de cuarto, 300 de medio y 100 de kilo',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Bolsas',
        cantidad: 1.0,
        precioUnitarioCompra: 7.13,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2026-06-13T09:00:00.000',
    detalles: '10 bolsas de Córdoba',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 8.23,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2026-06-13T09:00:00.000',
    detalles: 'Pago a trabajadores',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Salario',
        cantidad: 5.0,
        precioUnitarioCompra: 1000.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Etiquetas Sayula',
    fecha: '2026-06-25T09:00:00.000',
    detalles: 'Etiquetas 50 plantillas de 20',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Etiquetas',
        cantidad: 1.0,
        precioUnitarioCompra: 1.3,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2026-06-27T09:00:00.000',
    detalles: '10 bolsas de Córdoba',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 8.23,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2026-07-11T09:00:00.000',
    detalles: '10 bolsas de Córdoba',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 8.23,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2026-07-17T09:00:00.000',
    detalles: 'Pago trabajadores',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Salario',
        cantidad: 5.0,
        precioUnitarioCompra: 1000.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2026-07-21T09:00:00.000',
    detalles: 'pago registro de marca',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Trabajo/partes/No Merma',
        cantidad: 1.0,
        precioUnitarioCompra: 2813.77,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2026-07-22T09:00:00.000',
    detalles: 'interruptor 30a',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Trabajo/partes/No Merma',
        cantidad: 1.0,
        precioUnitarioCompra: 250.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2026-07-23T09:00:00.000',
    detalles: 'Centro de carga de 4 U',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Trabajo/partes/No Merma',
        cantidad: 1.0,
        precioUnitarioCompra: 564.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2026-07-23T09:00:00.000',
    detalles: 'Unidad Termica 40 A',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Trabajo/partes/No Merma',
        cantidad: 1.0,
        precioUnitarioCompra: 239.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2026-07-23T09:00:00.000',
    detalles: 'Cable AWG 10 10M',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Trabajo/partes/No Merma',
        cantidad: 1.0,
        precioUnitarioCompra: 260.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2026-07-23T09:00:00.000',
    detalles: 'interruptor  40A',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Trabajo/partes/No Merma',
        cantidad: 1.0,
        precioUnitarioCompra: 833.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Sin techo',
    fecha: '2026-07-23T09:00:00.000',
    detalles: 'Cafe culero del sin techo No supe ni cuanto es ni a cuanto se lo vendio 4.5KG',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 5.0,
        precioUnitarioCompra: 112.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2026-07-23T09:00:00.000',
    detalles: 'Macio instalacion',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Salario',
        cantidad: 1.0,
        precioUnitarioCompra: 300.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2026-07-25T09:00:00.000',
    detalles: 'Córdoba 10 bolsas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 8.23,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Gas',
    fecha: '2026-07-29T09:00:00.000',
    detalles: 'Refill tanque gas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Gas',
        cantidad: 1.0,
        precioUnitarioCompra: 592.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2026-08-08T09:00:00.000',
    detalles: 'Cafe Córdoba',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 8.23,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2026-08-22T09:00:00.000',
    detalles: 'Cafe Córdoba',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 8.23,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Plasticos Mexico',
    fecha: '2026-08-22T09:00:00.000',
    detalles: 'Bolsas 2000',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Bolsas',
        cantidad: 2.0,
        precioUnitarioCompra: 7.16,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2026-08-22T09:00:00.000',
    detalles: 'Pago trabajadores (Solo yo y mane)',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Salario',
        cantidad: 2.0,
        precioUnitarioCompra: 1250.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Ramiro',
    fecha: '2026-08-24T09:00:00.000',
    detalles: '130 x 24 kilos cafe verde ramiro',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 24.0,
        precioUnitarioCompra: 130.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fanta',
    fecha: '2026-08-26T09:00:00.000',
    detalles: 'Fanta 1.7145 kilos a 140',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 2.0,
        precioUnitarioCompra: 140.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Etiquetas Sayula',
    fecha: '2026-09-03T09:00:00.000',
    detalles: '50 laminas de etiquetas sayula',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Etiquetas',
        cantidad: 1.0,
        precioUnitarioCompra: 1.3,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2026-09-05T09:00:00.000',
    detalles: 'Cafe Córdoba',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 8.23,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2026-09-06T09:00:00.000',
    detalles: 'Dinero para chonfi por ayudar',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Salario',
        cantidad: 1.0,
        precioUnitarioCompra: 200.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2026-09-08T09:00:00.000',
    detalles: 'Cafe de un muchacho, cafe verde baja calidad 120 el kilo fueron 10kg',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 10.0,
        precioUnitarioCompra: 120.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2026-09-08T09:00:00.000',
    detalles: 'Pago por traer etiquetas al camionero',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Salario',
        cantidad: 1.0,
        precioUnitarioCompra: 50.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'tablitas',
    fecha: '2026-09-09T09:00:00.000',
    detalles: 'Reparacion del arnero',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Trabajo/partes/No Merma',
        cantidad: 1.0,
        precioUnitarioCompra: 100.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Sin techo',
    fecha: '2026-09-13T09:00:00.000',
    detalles: 'Otros 500 pesos de mas cafe culero',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 4.0,
        precioUnitarioCompra: 125.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2026-09-19T09:00:00.000',
    detalles: '10 bolsas cordobas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 8.23,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Gas',
    fecha: '2026-09-26T09:00:00.000',
    detalles: 'Refill tanque',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Gas',
        cantidad: 1.0,
        precioUnitarioCompra: 607.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2026-10-03T09:00:00.000',
    detalles: '20 bolsas de codoba',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 1.2,
        precioUnitarioCompra: 8.23,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2026-10-11T09:00:00.000',
    detalles: 'pago a mi por ser cabron',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Salario',
        cantidad: 5.0,
        precioUnitarioCompra: 1.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2026-10-17T09:00:00.000',
    detalles: '10 bolsas de cordoba',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 8.23,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Llamas',
    fecha: '2026-10-27T09:00:00.000',
    detalles: '12 kilos de café verde revuelto',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe verde calidad premium',
        cantidad: 12.0,
        precioUnitarioCompra: 150.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2026-10-31T09:00:00.000',
    detalles: '10 bolsas de cordoba',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 8.23,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Vicente',
    fecha: '2026-11-02T09:00:00.000',
    detalles: '12 kilos moneador?',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 12.0,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Vicente',
    fecha: '2026-11-03T09:00:00.000',
    detalles: '3.5 kilos de bolita a 22 más redondeo',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 4.0,
        precioUnitarioCompra: 22.86,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'John Doe',
    fecha: '2026-11-03T09:00:00.000',
    detalles: '2 metres de aluminio pliego',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Trabajo/partes/No Merma',
        cantidad: 2.0,
        precioUnitarioCompra: 195.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'MercadoLibre',
    fecha: '2026-11-10T09:00:00.000',
    detalles: 'selladora de bolsas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Maquinaria',
        cantidad: 1.0,
        precioUnitarioCompra: 270.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Etiquetas Sayula',
    fecha: '2026-11-10T09:00:00.000',
    detalles: '20 etiquetas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Etiquetas',
        cantidad: 400.0,
        precioUnitarioCompra: 1.4,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Gas',
    fecha: '2026-11-11T09:00:00.000',
    detalles: 'refill tanque',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Gas',
        cantidad: 650.0,
        precioUnitarioCompra: 1.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Vicente',
    fecha: '2026-11-13T09:00:00.000',
    detalles: 'traída de las etiquetas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Trabajo/partes/No Merma',
        cantidad: 50.0,
        precioUnitarioCompra: 1.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Vicente',
    fecha: '2026-11-15T09:00:00.000',
    detalles: 'Cafe de la nora 25 fueron 6.5 kilo',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 7.0,
        precioUnitarioCompra: 24.92,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2026-11-16T09:00:00.000',
    detalles: '10 bolsas de cordoba',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 8.23,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Merma',
    fecha: '2026-11-17T09:00:00.000',
    detalles: 'le voy a descontar a vero 400 pesos por no ser culo',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Merma',
        cantidad: 400.0,
        precioUnitarioCompra: 1.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Etiquetas Sayula',
    fecha: '2026-11-17T09:00:00.000',
    detalles: 'Sellos',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Trabajo/partes/No Merma',
        cantidad: 450.0,
        precioUnitarioCompra: 1.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2026-11-17T09:00:00.000',
    detalles: 'pago de Elias',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Trabajo/partes/No Merma',
        cantidad: 200.0,
        precioUnitarioCompra: 1.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2026-11-20T09:00:00.000',
    detalles: '11.8 kilos de café a la del cafecito a 25',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 11.8,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2026-11-22T09:00:00.000',
    detalles: '4.1 kilos de cafe a la del cafecito a 25',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 4.0,
        precioUnitarioCompra: 24.88,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Valdivia',
    fecha: '2026-11-26T09:00:00.000',
    detalles: 'Trabajo de elias despulpadora',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Trabajo/partes/No Merma',
        cantidad: 270.0,
        precioUnitarioCompra: 1.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Fernando/Armando',
    fecha: '2026-11-29T09:00:00.000',
    detalles: '10 bolsas de cordoba',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cordoba',
        cantidad: 600.0,
        precioUnitarioCompra: 8.23,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Etiquetas Sayula',
    fecha: '2026-11-29T09:00:00.000',
    detalles: 'Nuevo sello para eliminar etiquetas',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Trabajo/partes/No Merma',
        cantidad: 200.0,
        precioUnitarioCompra: 1.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Raul el chirul',
    fecha: '2026-12-03T09:00:00.000',
    detalles: '28 kilos a 25, estaba dos tres',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 28.0,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Raul el chirul',
    fecha: '2026-12-04T09:00:00.000',
    detalles: '17 kilos a 25, estaba dos tres',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 17.0,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Joaquín Vázquez',
    fecha: '2026-12-04T09:00:00.000',
    detalles: '44 kilos a 25, estaba dos tres',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 44.0,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'muchacho de Italika moto',
    fecha: '2026-12-05T09:00:00.000',
    detalles: '26 kilos a 25, god',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 26.0,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Jose ramon',
    fecha: '2026-12-06T09:00:00.000',
    detalles: '22 kilos a 25, ahí dos tres',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 22.0,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'lucero',
    fecha: '2026-12-07T09:00:00.000',
    detalles: '18 kilos a 25, god',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 18.0,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Joaquín Vázquez',
    fecha: '2026-12-07T09:00:00.000',
    detalles: '13 kilos a 25 ahí dos tes',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 13.0,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Llamas',
    fecha: '2026-12-07T09:00:00.000',
    detalles: '19 kilos a 25, ahí dos tres',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 19.0,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Mercedes',
    fecha: '2026-12-08T09:00:00.000',
    detalles: 'Este ano no fue bueno',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 8.0,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Mercedes',
    fecha: '2026-12-08T09:00:00.000',
    detalles: 'Este ano no fue bueno',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 22.0,
        precioUnitarioCompra: 25.45,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Joaquín Vázquez',
    fecha: '2026-12-09T09:00:00.000',
    detalles: '24 kilos a 25, culero',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 24.0,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
  CompraInicial(
    proveedor: 'Vicente',
    fecha: '2026-12-10T09:00:00.000',
    detalles: '33 kilos de cafe bueno a 25',
    pagado: true,
    detallesCompra: [
      DetalleCompraInicial(
        articulo: 'Cafe cereza',
        cantidad: 33.0,
        precioUnitarioCompra: 25.0,
      ),
    ],
  ),
];

/// Cabecera de una compra junto con sus detalles.
class CompraInicial {
  /// Nombre exacto del proveedor en `seed_data_proveedores.dart`.
  final String proveedor;

  /// Fecha en formato ISO 8601, por ejemplo `2024-01-01T09:00:00.000`.
  final String fecha;

  /// Descripción opcional.
  final String? detalles;

  /// `true` si ya está pagada.
  final bool pagado;

  /// Artículos de esta compra.
  final List<DetalleCompraInicial> detallesCompra;

  const CompraInicial({
    required this.proveedor,
    required this.fecha,
    this.detalles,
    this.pagado = false,
    this.detallesCompra = const [],
  });
}

/// Artículo y precio de una línea de la compra.
class DetalleCompraInicial {
  /// Nombre exacto del artículo en `seed_data_articulos.dart`.
  final String articulo;

  /// Cantidad; debe ser mayor que cero.
  final double cantidad;

  /// Precio unitario de compra.
  final double precioUnitarioCompra;

  const DetalleCompraInicial({
    required this.articulo,
    required this.cantidad,
    required this.precioUnitarioCompra,
  });
}
