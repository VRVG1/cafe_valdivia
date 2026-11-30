// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'venta_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(VentaNotifier)
final ventaProvider = VentaNotifierProvider._();

final class VentaNotifierProvider
    extends $AsyncNotifierProvider<VentaNotifier, List<Map<String, dynamic>>> {
  VentaNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'ventaProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$ventaNotifierHash();

  @$internal
  @override
  VentaNotifier create() => VentaNotifier();
}

String _$ventaNotifierHash() => r'c27888266f0af597b988d7b0365b5df195260103';

abstract class _$VentaNotifier
    extends $AsyncNotifier<List<Map<String, dynamic>>> {
  FutureOr<List<Map<String, dynamic>>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<List<Map<String, dynamic>>>,
              List<Map<String, dynamic>>
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<Map<String, dynamic>>>,
                List<Map<String, dynamic>>
              >,
              AsyncValue<List<Map<String, dynamic>>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(ventaDetallada)
final ventaDetalladaProvider = VentaDetalladaFamily._();

final class VentaDetalladaProvider
    extends
        $FunctionalProvider<
          AsyncValue<Map<String, dynamic>>,
          Map<String, dynamic>,
          FutureOr<Map<String, dynamic>>
        >
    with
        $FutureModifier<Map<String, dynamic>>,
        $FutureProvider<Map<String, dynamic>> {
  VentaDetalladaProvider._({
    required VentaDetalladaFamily super.from,
    required int super.argument,
  }) : super(
         retry: null,
         name: r'ventaDetalladaProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$ventaDetalladaHash();

  @override
  String toString() {
    return r'ventaDetalladaProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<Map<String, dynamic>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<Map<String, dynamic>> create(Ref ref) {
    final argument = this.argument as int;
    return ventaDetallada(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is VentaDetalladaProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$ventaDetalladaHash() => r'99b9ae002c7a8fb9f1a370cb302080355e689d1c';

final class VentaDetalladaFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<Map<String, dynamic>>, int> {
  VentaDetalladaFamily._()
    : super(
        retry: null,
        name: r'ventaDetalladaProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  VentaDetalladaProvider call(int id) =>
      VentaDetalladaProvider._(argument: id, from: this);

  @override
  String toString() => r'ventaDetalladaProvider';
}

@ProviderFor(ventasPorDia)
final ventasPorDiaProvider = VentasPorDiaFamily._();

final class VentasPorDiaProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Map<String, dynamic>>>,
          List<Map<String, dynamic>>,
          FutureOr<List<Map<String, dynamic>>>
        >
    with
        $FutureModifier<List<Map<String, dynamic>>>,
        $FutureProvider<List<Map<String, dynamic>>> {
  VentasPorDiaProvider._({
    required VentasPorDiaFamily super.from,
    required RangoFechas super.argument,
  }) : super(
         retry: null,
         name: r'ventasPorDiaProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$ventasPorDiaHash();

  @override
  String toString() {
    return r'ventasPorDiaProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<List<Map<String, dynamic>>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Map<String, dynamic>>> create(Ref ref) {
    final argument = this.argument as RangoFechas;
    return ventasPorDia(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is VentasPorDiaProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$ventasPorDiaHash() => r'295596683f0a996ba7bced297e75cb66de223d42';

final class VentasPorDiaFamily extends $Family
    with
        $FunctionalFamilyOverride<
          FutureOr<List<Map<String, dynamic>>>,
          RangoFechas
        > {
  VentasPorDiaFamily._()
    : super(
        retry: null,
        name: r'ventasPorDiaProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  VentasPorDiaProvider call(RangoFechas rango) =>
      VentasPorDiaProvider._(argument: rango, from: this);

  @override
  String toString() => r'ventasPorDiaProvider';
}

@ProviderFor(ventasfiltrados)
final ventasfiltradosProvider = VentasfiltradosProvider._();

final class VentasfiltradosProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Map<String, dynamic>>>,
          List<Map<String, dynamic>>,
          FutureOr<List<Map<String, dynamic>>>
        >
    with
        $FutureModifier<List<Map<String, dynamic>>>,
        $FutureProvider<List<Map<String, dynamic>>> {
  VentasfiltradosProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'ventasfiltradosProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$ventasfiltradosHash();

  @$internal
  @override
  $FutureProviderElement<List<Map<String, dynamic>>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<Map<String, dynamic>>> create(Ref ref) {
    return ventasfiltrados(ref);
  }
}

String _$ventasfiltradosHash() => r'5429cdddcd646f955f996f241232d8a054629c5c';
