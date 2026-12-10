// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'read_flags_storage.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(sharedPreferences)
final sharedPreferencesProvider = SharedPreferencesProvider._();

final class SharedPreferencesProvider
    extends
        $FunctionalProvider<
          SharedPreferences,
          SharedPreferences,
          SharedPreferences
        >
    with $Provider<SharedPreferences> {
  SharedPreferencesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'sharedPreferencesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$sharedPreferencesHash();

  @$internal
  @override
  $ProviderElement<SharedPreferences> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SharedPreferences create(Ref ref) {
    return sharedPreferences(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SharedPreferences value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SharedPreferences>(value),
    );
  }
}

String _$sharedPreferencesHash() => r'76b4067846bb8ffa10d33825a2a56844d9300fd6';

@ProviderFor(readFlagsStorage)
final readFlagsStorageProvider = ReadFlagsStorageProvider._();

final class ReadFlagsStorageProvider
    extends
        $FunctionalProvider<
          ReadFlagsStorage,
          ReadFlagsStorage,
          ReadFlagsStorage
        >
    with $Provider<ReadFlagsStorage> {
  ReadFlagsStorageProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'readFlagsStorageProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$readFlagsStorageHash();

  @$internal
  @override
  $ProviderElement<ReadFlagsStorage> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ReadFlagsStorage create(Ref ref) {
    return readFlagsStorage(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ReadFlagsStorage value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ReadFlagsStorage>(value),
    );
  }
}

String _$readFlagsStorageHash() => r'c600d0541a5de6f7112fa8280afb20ec3ed8be0a';
