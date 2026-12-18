// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'filtro_busqueda_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(FiltroBusquedaNotifier)
final filtroBusquedaProvider = FiltroBusquedaNotifierProvider._();

final class FiltroBusquedaNotifierProvider
    extends $NotifierProvider<FiltroBusquedaNotifier, FiltroBusqueda> {
  FiltroBusquedaNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'filtroBusquedaProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$filtroBusquedaNotifierHash();

  @$internal
  @override
  FiltroBusquedaNotifier create() => FiltroBusquedaNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FiltroBusqueda value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FiltroBusqueda>(value),
    );
  }
}

String _$filtroBusquedaNotifierHash() =>
    r'fe60cc2aead5deb77a0ef7c97446f517a614a9e0';

abstract class _$FiltroBusquedaNotifier extends $Notifier<FiltroBusqueda> {
  FiltroBusqueda build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<FiltroBusqueda, FiltroBusqueda>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<FiltroBusqueda, FiltroBusqueda>,
              FiltroBusqueda,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
