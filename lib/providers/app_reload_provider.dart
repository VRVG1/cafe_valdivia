import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Señal global para volver a montar la pantalla principal.
///
/// Se incrementa cuando se reemplaza la base de datos para que los providers
/// con datos en caché se descarten y vuelvan a consultar el archivo importado.
class AppReloadState extends Notifier<int> {
  @override
  int build() => 0;

  void reload() => state++;
}

final appReloadProvider = NotifierProvider<AppReloadState, int>(
  AppReloadState.new,
);
