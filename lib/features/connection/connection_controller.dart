import 'dart:async';

import 'package:zappit/core/barrel_files/riverpod_core.dart';
import 'package:zappit/core/firebase/session_repository.dart';
import 'package:zappit/core/realtime/zappit_channel.dart';
import 'package:zappit/core/storage/preferences.dart';
import 'package:zappit/protocol/messages.dart';

part 'connection_controller.g.dart';

enum ConnectionPhase {
  /// The app itself is not connected to Ably. Red.
  offline,

  /// No browser online on the channel. Red, "Can't reach a browser" glass.
  noBrowser,

  /// A selected browser is online. Green.
  connected,
}

class ConnectionStatus {
  const ConnectionStatus({required this.phase, this.selected, this.browsers = const []});

  final ConnectionPhase phase;
  final BrowserInstance? selected;
  final List<BrowserInstance> browsers;

  bool get isGreen => phase == ConnectionPhase.connected;
  bool get canSendCommands => phase == ConnectionPhase.connected && selected != null;
  String? get selectedLabel => selected?.displayName;
}

/// Combines the app's Ably connection, browser presence and the selected
/// instance into one status. An account has one browser (the phone joins the
/// browser's account), so there is nothing to choose: when the selection is
/// empty or stale, the online browser is selected (same rule as the extension).
@Riverpod(keepAlive: true)
ConnectionStatus connectionStatus(Ref ref) {
  final connected = ref.watch(ablyConnectedProvider).value ?? false;
  final browsers = ref.watch(browserPresenceProvider);
  final selectedId = ref.watch(selectedInstanceIdProvider).value;

  if (!connected) return ConnectionStatus(phase: ConnectionPhase.offline, browsers: browsers);
  if (browsers.isEmpty) return const ConnectionStatus(phase: ConnectionPhase.noBrowser);

  final selected = browsers.where((b) => b.instanceId == selectedId).firstOrNull;
  if (selected != null) {
    return ConnectionStatus(phase: ConnectionPhase.connected, selected: selected, browsers: browsers);
  }

  final only = browsers.first;
  unawaited(ref
      .read(sessionRepositoryProvider)
      .selectIfVacant(only.instanceId, {for (final b in browsers) b.instanceId}));
  // Show it as selected right away; the transaction confirms it.
  return ConnectionStatus(phase: ConnectionPhase.connected, selected: only, browsers: browsers);
}

/// Instance id commands go to, or null.
@Riverpod(keepAlive: true)
String? targetInstanceId(Ref ref) => ref.watch(connectionStatusProvider).selected?.instanceId;

/// Name of the browser this phone is connected to, kept on the phone so the
/// status line shows it while the browser is offline too. Set when a QR scan
/// connects and whenever the browser is online.
@Riverpod(keepAlive: true)
class PairedBrowserLabel extends _$PairedBrowserLabel {
  static const _key = 'pairedBrowserLabel';

  @override
  String? build() {
    ref.listen(connectionStatusProvider.select((s) => s.selectedLabel), (_, label) {
      if (label != null) set(label);
    });
    return ref.read(connectionStatusProvider).selectedLabel ?? ref.read(preferencesProvider).instance.getString(_key);
  }

  void set(String label) {
    if (label.isEmpty || label == state) return;
    state = label;
    ref.read(preferencesProvider).instance.setString(_key, label);
  }
}
