// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Emits when an optimistic save rolls back so the UI can show a snackbar.

@ProviderFor(SaveFailureController)
final saveFailureControllerProvider = SaveFailureControllerProvider._();

/// Emits when an optimistic save rolls back so the UI can show a snackbar.
final class SaveFailureControllerProvider
    extends $NotifierProvider<SaveFailureController, SaveFailureEvent?> {
  /// Emits when an optimistic save rolls back so the UI can show a snackbar.
  SaveFailureControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'saveFailureControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$saveFailureControllerHash();

  @$internal
  @override
  SaveFailureController create() => SaveFailureController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SaveFailureEvent? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SaveFailureEvent?>(value),
    );
  }
}

String _$saveFailureControllerHash() =>
    r'cffc20895cccbf225c9336ad8a1dd9a98808c308';

/// Emits when an optimistic save rolls back so the UI can show a snackbar.

abstract class _$SaveFailureController extends $Notifier<SaveFailureEvent?> {
  SaveFailureEvent? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<SaveFailureEvent?, SaveFailureEvent?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SaveFailureEvent?, SaveFailureEvent?>,
              SaveFailureEvent?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(NoticesController)
final noticesControllerProvider = NoticesControllerProvider._();

final class NoticesControllerProvider
    extends $AsyncNotifierProvider<NoticesController, NoticesViewState> {
  NoticesControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: _noRetry,
        name: r'noticesControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticesControllerHash();

  @$internal
  @override
  NoticesController create() => NoticesController();
}

String _$noticesControllerHash() => r'c381441ab429feeeb2f74fe7cd1ab1884ae59566';

abstract class _$NoticesController extends $AsyncNotifier<NoticesViewState> {
  FutureOr<NoticesViewState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<NoticesViewState>, NoticesViewState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<NoticesViewState>, NoticesViewState>,
              AsyncValue<NoticesViewState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
