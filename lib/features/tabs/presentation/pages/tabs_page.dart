import 'dart:async';

import 'package:zappit/core/barrel_files/riverpod_core.dart';
import 'package:zappit/core/barrel_files/ui_core.dart';
import 'package:zappit/core/firebase/browser_tabs_repository.dart';
import 'package:zappit/core/realtime/command_bus.dart';
import 'package:zappit/core/utils/haptic_utils.dart';
import 'package:zappit/features/connection/connection_controller.dart';
import 'package:zappit/features/connection/presentation/browser_unreachable_card.dart';
import 'package:zappit/features/connection/presentation/connection_status_line.dart';
import 'package:zappit/features/remote/controllers/target_controller.dart';
import 'package:zappit/features/remote/presentation/widgets/mode_views.dart';
import 'package:zappit/protocol/messages.dart';
import 'package:zappit/protocol/protocol.dart';
import 'package:zappit/protocol/remote_command.dart';
import 'package:zappit/shared/widgets/ds/ds.dart';
import 'package:zappit/core/barrel_files/localization.dart';

/// Open tabs of the selected browser, grouped by window. Tapping a tab
/// activates it in the browser, which makes it the new target.
///
/// The extension writes the tab list to Firestore only while this screen is
/// visible: `watch_tabs` when shown, `unwatch_tabs` when hidden.
class TabsPage extends ConsumerStatefulWidget {
  const TabsPage({super.key});

  @override
  ConsumerState<TabsPage> createState() => _TabsPageState();
}

class _TabsPageState extends ConsumerState<TabsPage> with WidgetsBindingObserver {
  String? _watching;

  /// Kept in a field: `ref` can't be used in [dispose].
  late final CommandBus _bus;

  /// False while another tab or a full-screen page covers this one. The tab
  /// shell keeps the page alive with its tickers off, and its route location
  /// stays `/tabs`, so the location doesn't tell.
  bool _visible = false;

  /// The last list of browser [_lastInstanceId]. The browser deletes its list
  /// when this page is left, so coming back shows this one until the new list
  /// arrives, instead of a spinner.
  BrowserTabsSnapshot? _last;
  String? _lastInstanceId;

  @override
  void initState() {
    super.initState();
    _bus = ref.read(commandBusProvider);
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _unwatch();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _sync();
    } else if (state == AppLifecycleState.paused) {
      _unwatch();
    }
  }

  /// Asks the browser for its tabs while they are on screen, else stops it.
  void _sync() {
    final status = ref.read(connectionStatusProvider);
    if (_visible && status.canSendCommands) {
      _watch(status.selected?.instanceId);
    } else {
      _unwatch();
    }
  }

  void _watch(String? instanceId) {
    if (instanceId == null || _watching == instanceId) return;
    _watching = instanceId;
    unawaited(_bus.send(const RemoteCommand.watchTabs(), handleErrors: false));
  }

  void _unwatch() {
    if (_watching == null) return;
    _watching = null;
    unawaited(_bus.send(const RemoteCommand.unwatchTabs(), handleErrors: false));
  }

  Future<void> _activate(BrowserTab tab) async {
    HapticUtils.hapticFeedback(HapticType.light);
    await ref.read(commandBusProvider).send(RemoteCommand.activateTab(tabId: tab.tabId, windowId: tab.windowId));
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final status = ref.watch(connectionStatusProvider);
    final instanceId = status.selected?.instanceId;

    _visible = TickerMode.valuesOf(context).enabled;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _sync();
    });

    // Another phone left its Tabs page: the browser stopped and deleted the
    // list for all phones. Ask again.
    if (instanceId != null) {
      if (_lastInstanceId != instanceId) {
        _lastInstanceId = instanceId;
        _last = null;
      }
      _last = ref.watch(browserTabsProvider(instanceId)).value ?? _last;
      ref.listen(browserTabsProvider(instanceId), (previous, next) {
        if (previous?.value == null || !next.hasValue || next.value != null) return;
        _watching = null;
        _sync();
      });
    }

    final connected = instanceId != null && status.canSendCommands;

    // Fold layout: the favourites as a list at the top of the left pane; the status
    // line and the windows in the right pane. Not connected: the card in the
    // middle of the screen.
    if (context.isFold) {
      return Scaffold(
        backgroundColor: t.bgBase,
        body: SafeArea(
          left: false,
          right: false,
          child: Stack(
            children: [
              FoldSplit(
                top: AppTokens.space2,
                // Level with the first window's title on the right.
                left: connected
                    ? const Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(height: 52),
                      Expanded(child: FavoriteSitesList()),
                    ])
                    : const SizedBox.shrink(),
                right: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Center(child: Padding(
                      padding: EdgeInsets.only(bottom: AppTokens.space4),
                      child: ConnectionStatusLine(),
                    )),
                    if (connected) Expanded(child: _TabList(snapshot: _last, onTap: _activate, fold: true)),
                  ],
                ),
              ),
              if (!connected) Padding(padding: EdgeInsets.only(right: FoldOrigin.of(context)), child: const BrowserUnreachableCard()),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: t.bgBase,
      body: SafeArea(
        bottom: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: AppTokens.contentMaxWidth + 64),
            child: Column(
              children: [
                const SizedBox(height: AppTokens.space2),
                const ConnectionStatusLine(),
                if (instanceId != null && status.canSendCommands) ...[
                  // The supported sites, as under "Nothing playing", then the open tabs.
                  const SizedBox(height: AppTokens.space6),
                  const SiteStrip(),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: AppTokens.space4),
                    child: Divider(height: 1, thickness: 1, color: t.hairline),
                  ),
                ],
                Expanded(
                  child: instanceId == null || !status.canSendCommands ? const BrowserUnreachableCard() : _TabList(snapshot: _last, onTap: _activate),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TabList extends ConsumerWidget {
  const _TabList({required this.snapshot, required this.onTap, this.fold = false});

  /// Null until the first list arrives.
  final BrowserTabsSnapshot? snapshot;

  /// In the fold layout's right pane: the pane gives the side space.
  final bool fold;
  final ValueChanged<BrowserTab> onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    final targetTabId = ref.watch(targetProvider.select((t) => t?.tabId));
    final snapshot = this.snapshot;

    if (snapshot == null || snapshot.tabs.isEmpty) {
      return Center(
        child: snapshot == null
            ? CircularProgressIndicator(strokeWidth: 2, color: t.inkMuted)
            : Text(S.of(context).noOpenTabs, style: AppText.body.copyWith(color: t.inkMuted)),
      );
    }

    final windows = snapshot.byWindow.entries.toList();
    return ListView(
      padding: fold
          ? const EdgeInsets.fromLTRB(0, AppTokens.space4, 0, AppTokens.space6)
          : EdgeInsets.fromLTRB(AppTokens.space4, AppTokens.space6, AppTokens.space4, context.isTablet ? AppTokens.tabBarGapTablet : AppTokens.space6),
      children: [
        for (var w = 0; w < windows.length; w++) ...[
          if (w > 0) const SizedBox(height: AppTokens.space6),
          ZpSectionTitle(S.of(context).windowNumber(w + 1)),
          ZpGroup(
            children: [
              for (final tab in windows[w].value)
                ZpTabRow(
                  title: tab.title.isEmpty ? (tab.host ?? S.of(context).untitled) : tab.title,
                  host: tab.host ?? '',
                  monogram: _monogram(tab),
                  favIconUrl: tab.favIconUrl,
                  isTarget: tab.tabId == targetTabId,
                  onTap: () => onTap(tab),
                ),
            ],
          ),
        ],
      ],
    );
  }

  String _monogram(BrowserTab tab) => switch (tab.site) {
    Site.youtube || Site.shorts => 'YT',
    Site.netflix => 'N',
    Site.tiktok => 'T',
    Site.reels => 'IG',
    _ => (tab.host ?? tab.title),
  };
}
