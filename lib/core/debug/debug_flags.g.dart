// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'debug_flags.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(debugFlagsStore)
final debugFlagsStoreProvider = DebugFlagsStoreProvider._();

final class DebugFlagsStoreProvider
    extends
        $FunctionalProvider<DebugFlagsStore, DebugFlagsStore, DebugFlagsStore>
    with $Provider<DebugFlagsStore> {
  DebugFlagsStoreProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'debugFlagsStoreProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$debugFlagsStoreHash();

  @$internal
  @override
  $ProviderElement<DebugFlagsStore> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DebugFlagsStore create(Ref ref) {
    return debugFlagsStore(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DebugFlagsStore value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DebugFlagsStore>(value),
    );
  }
}

String _$debugFlagsStoreHash() => r'ba5fefe023eea1275f8524d50c7fcce3b7712aea';
