import 'package:zappit/core/barrel_files/riverpod_core.dart';
import 'package:zappit/core/barrel_files/ui_core.dart';
import 'package:zappit/features/connection/presentation/browser_unreachable_card.dart';
import 'package:zappit/features/connection/presentation/connection_status_line.dart';
import 'package:zappit/features/remote/controllers/remote_controller.dart';
import 'package:zappit/features/remote/controllers/remote_mode.dart';
import 'package:zappit/features/remote/controllers/target_controller.dart';
import 'package:zappit/features/remote/presentation/widgets/dpad_panel.dart';
import 'package:zappit/features/remote/presentation/widgets/mode_views.dart';
import 'package:zappit/protocol/messages.dart';
import 'package:zappit/protocol/remote_command.dart';
import 'package:zappit/shared/widgets/ds/ds.dart';
import 'package:zappit/core/barrel_files/localization.dart';

/// The glass covers (UI Strategies): Not connected, YouTube Up next, and
/// Choose next video. Covers the remote, not the nav.
/// Whether a glass cover is up. The header's status line is then hidden: the
/// Not connected cover draws its own (where Tabs has it), the others get one
/// on top of the glass at the header's place (`RemotePage`).
bool glassShown(RemoteMode mode, EndScreenMode endScreen) =>
    mode == RemoteMode.disconnected ||
    (mode == RemoteMode.playing && endScreen != EndScreenMode.none);

/// Top space the covers leave for the status line drawn over them: the
/// header's row (8 + 48 + 4) plus the line itself and a gap. Adjust here.
const double statusLineClearance =
    AppTokens.space2 + AppTokens.targetMin + 4 + 24;

class GlassOverlay extends ConsumerWidget {
  const GlassOverlay({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(remoteModeProvider);
    final endScreen = ref.watch(endScreenModeProvider);

    final Widget? child = switch (mode) {
      RemoteMode.disconnected => const BrowserUnreachableCard(
        key: ValueKey('disconnected'),
      ),
      RemoteMode.playing => switch (endScreen) {
        EndScreenMode.upNext => const _UpNext(key: ValueKey('upnext')),
        EndScreenMode.pick => const _PickNext(key: ValueKey('pick')),
        EndScreenMode.none => null,
      },
      _ => null,
    };

    if (context.isFold) return _foldCover(context, mode, child);

    return IgnorePointer(
      ignoring: child == null,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 220),
        child: child == null
            ? const SizedBox.expand(key: ValueKey('none'))
            : mode == RemoteMode.disconnected
            // Laid out as the Tabs page's (status line at the top, the card
            // centred below it), so the two tabs look the same.
            ? ZpGlass(
                key: child.key,
                padding: EdgeInsets.zero,
                child: SafeArea(
                  bottom: false,
                  child: Column(
                    children: [
                      const SizedBox(height: AppTokens.space2),
                      const ConnectionStatusLine(),
                      Expanded(child: child),
                    ],
                  ),
                ),
              )
            : ZpGlass(
                key: child.key,
                // The bottom gap is the same as under the d-pad on YouTube home
                // (RemotePage's scroll padding).
                padding: EdgeInsets.fromLTRB(
                  // The same side padding as the remote page, so the d-pad is as wide.
                  context.isTablet ? AppTokens.space8 : AppTokens.space4,
                  AppTokens.space6,
                  context.isTablet ? AppTokens.space8 : AppTokens.space4,
                  context.isTablet
                      ? AppTokens.tabBarGapTablet
                      : AppTokens.space2,
                ),
                // RemotePage draws the status line over the glass at the header's
                // place; start the content below it so they never overlap.
                child: SafeArea(
                  bottom: false,
                  child: Padding(
                    padding: const EdgeInsets.only(top: statusLineClearance),
                    child: child,
                  ),
                ),
              ),
      ),
    );
  }
}

/// Fold layout: Not connected is a card in the middle of the screen (the one
/// thing allowed over the hinge), its status line where the top bar has it;
/// Up next and the picker fill the right pane under the status line, which
/// the page draws over the glass.
Widget _foldCover(BuildContext context, RemoteMode mode, Widget? child) {
  final origin = FoldOrigin.of(context);
  return IgnorePointer(
    ignoring: child == null,
    child: AnimatedSwitcher(
      duration: const Duration(milliseconds: 220),
      child: child == null
          ? const SizedBox.expand(key: ValueKey('none'))
          : mode == RemoteMode.disconnected
          ? ZpGlass(
              key: child.key,
              padding: EdgeInsets.zero,
              child: Stack(
                children: [
                  const SafeArea(
                    left: false,
                    right: false,
                    child: FoldSplit(
                      top: AppTokens.space2,
                      left: SizedBox.shrink(),
                      right: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [SizedBox(height: AppTokens.targetMin + 4), ConnectionStatusLine()],
                      ),
                    ),
                  ),
                  // Centred on the screen, not on the page beside the rail.
                  Padding(padding: EdgeInsets.only(right: origin), child: child),
                ],
              ),
            )
          : ZpGlass(
              key: child.key,
              padding: EdgeInsets.zero,
              child: SafeArea(
                left: false,
                right: false,
                child: FoldSplit(
                  top: statusLineClearance,
                  bottom: AppTokens.space3,
                  left: const SizedBox.shrink(),
                  right: child,
                ),
              ),
            ),
    ),
  );
}

/// YouTube end screen: "Up next · plays in 8 s", Cancel / Play now.
class _UpNext extends ConsumerWidget {
  const _UpNext({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    final state = ref.watch(siteStateControllerProvider);
    final controller = ref.read(remoteControllerProvider);
    final countdown = state.endScreenCountdown;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: AppTokens.contentMaxWidth),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  // Small phones: smaller title (two lines still), tighter gaps.
                  final compact = VideoCardView.needsCompact(
                    context,
                    constraints.maxHeight - 40,
                  );
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          countdown != null
                              ? S.of(context).upNextCountdown(countdown)
                              : S.of(context).upNext,
                          textAlign: TextAlign.center,
                          style: AppText.body.copyWith(color: t.accentText),
                        ),
                        const SizedBox(height: AppTokens.space4),
                        Flexible(
                          child: VideoCardView(
                            card: state.endScreenCard,
                            flexible: true,
                            maxThumbnailHeight:
                                VideoCardView.maxThumbnailHeightOf(context),
                            compact: compact,
                            titleMaxLines: 2,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: ZpButton(
                    label: S.of(context).cancel,
                    height: 64,
                    textStyle: AppText.button.copyWith(fontSize: 18),
                    onPressed: controller.endScreenCancel,
                  ),
                ),
                const SizedBox(width: AppTokens.space3),
                Expanded(
                  child: ZpButton(
                    label: S.of(context).playNow,
                    height: 64,
                    style: ZpButtonStyle.ink,
                    icon: const Icon(Icons.play_arrow_rounded),
                    textStyle: AppText.button.copyWith(fontSize: 18),
                    onPressed: controller.endScreenPlayNow,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// After Cancel (or with autoplay off): pick the next video with ← → and Play.
class _PickNext extends ConsumerWidget {
  const _PickNext({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    final card = ref.watch(
      siteStateControllerProvider.select((s) => s.focusCard ?? s.endScreenCard),
    );
    final controller = ref.read(remoteControllerProvider);

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: AppTokens.contentMaxWidth),
        child: Column(
          children: [
            SizedBox(
              height: AppTokens.targetMin,
              width: double.infinity,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Text(
                    S.of(context).chooseNextVideo,
                    style: AppText.body.copyWith(color: t.inkMuted),
                  ),
                  Positioned(
                    right: 0,
                    child: IconButton(
                      tooltip: S.of(context).close,
                      onPressed: controller.endScreenDismiss,
                      icon: Icon(Icons.close_rounded, color: t.ink, size: 28),
                    ),
                  ),
                ],
              ),
            ),
            // The card takes the space left; its thumbnail shrinks when it is short.
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) => Center(
                  child: VideoCardView(
                    card: card,
                    flexible: true,
                    maxThumbnailHeight: VideoCardView.maxThumbnailHeightOf(
                      context,
                    ),
                    // Small phones: smaller title (two lines still), tighter gaps.
                    compact: VideoCardView.needsCompact(
                      context,
                      constraints.maxHeight,
                    ),
                    titleMaxLines: 2,
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppTokens.space3),
            DpadPanel(
              leftLabel: S.of(context).previousVideo,
              rightLabel: S.of(context).nextVideo,
              onLeft: () => controller.nav(NavDirection.left),
              onRight: () => controller.nav(NavDirection.right),
              playLabel: S.of(context).play,
              onPlay: controller.navSelect,
            ),
          ],
        ),
      ),
    );
  }
}
