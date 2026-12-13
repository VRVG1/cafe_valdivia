import 'package:cafe_valdivia/core/models/cuenta_digital.dart';
import 'package:cafe_valdivia/repositorys/base_repository.dart';
import 'package:cafe_valdivia/services/db_helper.dart';

/// Catálogo de bancos, tarjetas y billeteras digitales.
///
/// El saldo de cada cuenta no se guarda aquí: se registra por día en
/// `Caja_Cuenta` para conservar el historial de los cierres.
class CuentaDigitalRepository extends BaseRepository<CuentaDigital> {
  CuentaDigitalRepository(this.dbHelper);

  @override
  final DatabaseHelper dbHelper;

  @override
  final String tableName = 'Cuenta_Digital';

  @override
  final String idColumn = 'id_cuenta';

  @override
  String get entityName => 'Cuenta digital';

  @override
  CuentaDigital fromJson(Map<String, dynamic> map) =>
      CuentaDigital.fromJson(map);

  @override
  Map<String, dynamic> toJson(CuentaDigital entity) => entity.toJson();

  @override
  int? getId(CuentaDigital entity) => entity.id;

  Future<List<CuentaDigital>> obtenerActivas() async {
    final filas = await dbHelper.query(
      tableName,
      where: 'activo = 1',
      orderBy: 'tipo ASC, nombre ASC',
    );
    return filas.map(fromJson).toList();
  }
}
