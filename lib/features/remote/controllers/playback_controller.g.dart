// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'playback_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Ably `playback` from the selected browser: its media timeline. Null until
/// the first message for this browser, and when its target has no media. The
/// extension sends it again whenever the app joins or pings, since Ably
/// doesn't keep the last message.

@ProviderFor(playbackSnapshot)
final playbackSnapshotProvider = PlaybackSnapshotProvider._();

/// Ably `playback` from the selected browser: its media timeline. Null until
/// the first message for this browser, and when its target has no media. The
/// extension sends it again whenever the app joins or pings, since Ably
/// doesn't keep the last message.

final class PlaybackSnapshotProvider
    extends
        $FunctionalProvider<
          AsyncValue<PlaybackSnapshot?>,
          PlaybackSnapshot?,
          Stream<PlaybackSnapshot?>
        >
    with
        $FutureModifier<PlaybackSnapshot?>,
        $StreamProvider<PlaybackSnapshot?> {
  /// Ably `playback` from the selected browser: its media timeline. Null until
  /// the first message for this browser, and when its target has no media. The
  /// extension sends it again whenever the app joins or pings, since Ably
  /// doesn't keep the last message.
  PlaybackSnapshotProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'playbackSnapshotProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$playbackSnapshotHash();

  @$internal
  @override
  $StreamProviderElement<PlaybackSnapshot?> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<PlaybackSnapshot?> create(Ref ref) {
    return playbackSnapshot(ref);
  }
}

String _$playbackSnapshotHash() => r'5c8a260165b4e4cd31a2a8701d040a1f5ea99ea6';

/// Merges the `playback` messages with the app's optimistic updates.

@ProviderFor(PlaybackController)
final playbackControllerProvider = PlaybackControllerProvider._();

/// Merges the `playback` messages with the app's optimistic updates.
final class PlaybackControllerProvider
    extends $NotifierProvider<PlaybackController, PlaybackView> {
  /// Merges the `playback` messages with the app's optimistic updates.
  PlaybackControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'playbackControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$playbackControllerHash();

  @$internal
  @override
  PlaybackController create() => PlaybackController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PlaybackView value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PlaybackView>(value),
    );
  }
}

String _$playbackControllerHash() =>
    r'da90bb7972f377729681ed1882b6a70089798a63';

/// Merges the `playback` messages with the app's optimistic updates.

abstract class _$PlaybackController extends $Notifier<PlaybackView> {
  PlaybackView build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<PlaybackView, PlaybackView>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<PlaybackView, PlaybackView>,
              PlaybackView,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
