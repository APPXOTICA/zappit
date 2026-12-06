// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_settings_repository.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// This phone's settings.

@ProviderFor(UserSettingsController)
final userSettingsControllerProvider = UserSettingsControllerProvider._();

/// This phone's settings.
final class UserSettingsControllerProvider
    extends $NotifierProvider<UserSettingsController, UserSettings> {
  /// This phone's settings.
  UserSettingsControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'userSettingsControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userSettingsControllerHash();

  @$internal
  @override
  UserSettingsController create() => UserSettingsController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UserSettings value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UserSettings>(value),
    );
  }
}

String _$userSettingsControllerHash() =>
    r'd3a4a9f4aaa833842b423141bb8593ce80410d1b';

/// This phone's settings.

abstract class _$UserSettingsController extends $Notifier<UserSettings> {
  UserSettings build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<UserSettings, UserSettings>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<UserSettings, UserSettings>,
              UserSettings,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
