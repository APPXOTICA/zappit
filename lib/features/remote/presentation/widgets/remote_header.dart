import 'dart:math' as math;

import 'package:go_router/go_router.dart';
import 'package:zappit/core/barrel_files/riverpod_core.dart';
import 'package:zappit/core/barrel_files/ui_core.dart';
import 'package:zappit/core/routes/app_routes.dart';
import 'package:zappit/core/utils/app_notice.dart';
import 'package:zappit/features/connection/connection_controller.dart';
import 'package:zappit/features/connection/presentation/connection_status_line.dart';
import 'package:zappit/features/remote/controllers/remote_controller.dart';
import 'package:zappit/features/remote/controllers/remote_mode.dart';
import 'package:zappit/features/remote/controllers/target_controller.dart';
import 'package:zappit/features/remote/presentation/widgets/glass_overlays.dart';
import 'package:zappit/features/remote/presentation/widgets/link_panel.dart';
import 'package:zappit/protocol/protocol.dart';
import 'package:zappit/shared/widgets/ds/ds.dart';
import 'package:zappit/core/barrel_files/localization.dart';

/// Fixed header: top bar (remote settings · ‹ site badge › · open in app ·
/// open link; the middle stays empty without a site to show) and the connection pill. The arrows switch to the tab left or
/// right of the target tab.
class RemoteHeader extends ConsumerWidget {
  const RemoteHeader({super.key, this.showSettings = true});

  /// False in the fold layout: the remote settings button sits over the left
  /// pane ([RemoteSettingsButton]), the rest over the right pane.
  final bool showSettings;

  /// Width between (and including) the tab arrows on a tablet.
  static const _tabletSiteWidth = 320.0;

  /// The same over the fold layout's right pane.
  static const _foldSiteWidth = 248.0;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(remoteModeProvider);
    final target = ref.watch(targetProvider);
    final status = ref.watch(connectionStatusProvider);
    final controller = ref.read(remoteControllerProvider);

    final connected = status.phase == ConnectionPhase.connected;
    // A target tab whose address the extension can't read (new tab,
    // chrome://, web store) is `none` but still a tab: shown as "Web". No
    // target tab (minimised window) or not connected: the middle stays empty.
    final showSite = connected && target != null && target.tabId != null;
    final canOpenInApp = connected && mode == RemoteMode.playing && (target?.has(Capability.openInApp) ?? false);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: AppTokens.targetMin,
          child: LayoutBuilder(
            builder: (context, constraints) => Row(
              children: [
                Expanded(
                  child: Align(alignment: Alignment.centerLeft, child: showSettings ? const RemoteSettingsButton() : null),
                ),
                if (showSite)
                  // A fixed width, so the arrows stay put whatever the site
                  // name's length (repeated taps land on the same spot). Phone:
                  // all the room between the side buttons (each side keeps
                  // room for two). Tablet: [_tabletSiteWidth], as wide would
                  // put the arrows too far apart.
                  SizedBox(
                    width: math.max(
                      0,
                      context.isTablet
                          ? math.min(_tabletSiteWidth, constraints.maxWidth - 4 * AppTokens.targetMin)
                          : context.isFold
                          ? math.min(_foldSiteWidth, constraints.maxWidth - 4 * AppTokens.targetMin)
                          : constraints.maxWidth - 4 * AppTokens.targetMin,
                    ),
                    child: Row(
                      children: [
                        _TabArrow(right: false, enabled: target.hasLeftTab, onPressed: () => controller.switchTab(right: false)),
                        Expanded(
                          child: Center(
                            child: target.site == Site.none
                                ? const ZpSiteBadge(site: Site.generic)
                                : ZpSiteBadge(site: target.site, host: target.host, favIconUrl: target.favIconUrl),
                          ),
                        ),
                        _TabArrow(right: true, enabled: target.hasRightTab, onPressed: () => controller.switchTab(right: true)),
                      ],
                    ),
                  ),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      ZpIconButton(
                        size: ZpIconButtonSize.sm,
                        semanticLabel: S.of(context).playInApp,
                        onPressed: canOpenInApp ? controller.openInNativeApp : null,
                        onDisabledTap: () => AppNotice.snack(
                          !connected
                              ? S.of(context).connectBrowserFirst
                              : mode != RemoteMode.playing
                              ? S.of(context).playVideoFirst
                              : S.of(context).cantOpenOnPhone,
                        ),
                        child: const ZpImageIcon('assets/images/import.svg', size: 28),
                      ),
                      ZpIconButton(
                        size: ZpIconButtonSize.sm,
                        semanticLabel: S.of(context).openLinkInBrowser,
                        onPressed: connected ? () => showLinkPanel(context, ref) : null,
                        onDisabledTap: () => AppNotice.snack(S.of(context).connectBrowserFirst),
                        child: const ZpImageIcon('assets/images/open-in-browser.svg', size: 28),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 4),
        // Under a glass cover the page draws it on top of the glass instead
        // (`RemotePage`), so it stays sharp; this one keeps the space.
        Visibility(
          visible: !glassShown(mode, ref.watch(endScreenModeProvider)),
          maintainSize: true,
          maintainAnimation: true,
          maintainState: true,
          child: const ConnectionStatusLine(),
        ),
      ],
    );
  }
}

/// Opens the remote settings (top left of the remote).
class RemoteSettingsButton extends StatelessWidget {
  const RemoteSettingsButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ZpIconButton(
      size: ZpIconButtonSize.sm,
      semanticLabel: S.of(context).remoteSettings,
      onPressed: () => context.push(AppRoutes.remoteSettings),
      child: const Icon(Icons.tune_rounded, size: 28),
    );
  }
}

/// Small arrow beside the site badge: the tab to the left / right. Greyed
/// out when there is no tab on that side of the browser window.
class _TabArrow extends StatelessWidget {
  const _TabArrow({required this.right, required this.enabled, required this.onPressed});

  final bool right;
  final bool enabled;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    // Narrower than a full target (still 44 tall) so the site name fits
    // between the arrows on a 390 pt phone.
    return SizedBox(
      width: 32,
      child: ZpIconButton(
        size: ZpIconButtonSize.sm,
        semanticLabel: right ? S.of(context).nextTab : S.of(context).previousTab,
        onPressed: enabled ? onPressed : null,
        onDisabledTap: () => AppNotice.snack(S.of(context).noMoreTabs),
        child: Icon(right ? Icons.chevron_right_rounded : Icons.chevron_left_rounded, size: 22),
      ),
    );
  }
}
