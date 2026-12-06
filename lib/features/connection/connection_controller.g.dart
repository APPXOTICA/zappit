// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'connection_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Combines the app's Ably connection, browser presence and the selected
/// instance into one status. An account has one browser (the phone joins the
/// browser's account), so there is nothing to choose: when the selection is
/// empty or stale, the online browser is selected (same rule as the extension).

@ProviderFor(connectionStatus)
final connectionStatusProvider = ConnectionStatusProvider._();

/// Combines the app's Ably connection, browser presence and the selected
/// instance into one status. An account has one browser (the phone joins the
/// browser's account), so there is nothing to choose: when the selection is
/// empty or stale, the online browser is selected (same rule as the extension).

final class ConnectionStatusProvider
    extends
        $FunctionalProvider<
          ConnectionStatus,
          ConnectionStatus,
          ConnectionStatus
        >
    with $Provider<ConnectionStatus> {
  /// Combines the app's Ably connection, browser presence and the selected
  /// instance into one status. An account has one browser (the phone joins the
  /// browser's account), so there is nothing to choose: when the selection is
  /// empty or stale, the online browser is selected (same rule as the extension).
  ConnectionStatusProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'connectionStatusProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$connectionStatusHash();

  @$internal
  @override
  $ProviderElement<ConnectionStatus> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  ConnectionStatus create(Ref ref) {
    return connectionStatus(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ConnectionStatus value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ConnectionStatus>(value),
    );
  }
}

String _$connectionStatusHash() => r'73c4d1ee611ad24584d2f895ace1c6bd9f0a85f3';

/// Instance id commands go to, or null.

@ProviderFor(targetInstanceId)
final targetInstanceIdProvider = TargetInstanceIdProvider._();

/// Instance id commands go to, or null.

final class TargetInstanceIdProvider
    extends $FunctionalProvider<String?, String?, String?>
    with $Provider<String?> {
  /// Instance id commands go to, or null.
  TargetInstanceIdProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'targetInstanceIdProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$targetInstanceIdHash();

  @$internal
  @override
  $ProviderElement<String?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  String? create(Ref ref) {
    return targetInstanceId(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$targetInstanceIdHash() => r'1c6d31e0e9776af8b0ebeef396e74aae38baabf9';

/// Name of the browser this phone is connected to, kept on the phone so the
/// status line shows it while the browser is offline too. Set when a QR scan
/// connects and whenever the browser is online.

@ProviderFor(PairedBrowserLabel)
final pairedBrowserLabelProvider = PairedBrowserLabelProvider._();

/// Name of the browser this phone is connected to, kept on the phone so the
/// status line shows it while the browser is offline too. Set when a QR scan
/// connects and whenever the browser is online.
final class PairedBrowserLabelProvider
    extends $NotifierProvider<PairedBrowserLabel, String?> {
  /// Name of the browser this phone is connected to, kept on the phone so the
  /// status line shows it while the browser is offline too. Set when a QR scan
  /// connects and whenever the browser is online.
  PairedBrowserLabelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'pairedBrowserLabelProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$pairedBrowserLabelHash();

  @$internal
  @override
  PairedBrowserLabel create() => PairedBrowserLabel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String?>(value),
    );
  }
}

String _$pairedBrowserLabelHash() =>
    r'02e81475427c5d96f5dcfe88262c04b54a5587a7';

/// Name of the browser this phone is connected to, kept on the phone so the
/// status line shows it while the browser is offline too. Set when a QR scan
/// connects and whenever the browser is online.

abstract class _$PairedBrowserLabel extends $Notifier<String?> {
  String? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<String?, String?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String?, String?>,
              String?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
