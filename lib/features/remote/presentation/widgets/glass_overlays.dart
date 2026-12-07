import 'package:zappit/core/barrel_files/riverpod_core.dart';
import 'package:zappit/core/barrel_files/ui_core.dart';
import 'package:zappit/features/connection/presentation/browser_unreachable_card.dart';
import 'package:zappit/features/connection/presentation/connection_status_line.dart';
import 'package:zappit/features/remote/controllers/remote_controller.dart';
import 'package:zappit/features/remote/controllers/remote_mode.dart';
import 'package:zappit/features/remote/controllers/target_controller.dart';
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
bool glassShown(RemoteMode mode, EndScreenMode endScreen) => mode == RemoteMode.disconnected || (mode == RemoteMode.playing && endScreen != EndScreenMode.none);

class GlassOverlay extends ConsumerWidget {
  const GlassOverlay({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(remoteModeProvider);
    final endScreen = ref.watch(endScreenModeProvider);

    final Widget? child = switch (mode) {
      RemoteMode.disconnected => const BrowserUnreachableCard(key: ValueKey('disconnected')),
      RemoteMode.playing => switch (endScreen) {
        EndScreenMode.upNext => const _UpNext(key: ValueKey('upnext')),
        EndScreenMode.pick => const _PickNext(key: ValueKey('pick')),
        EndScreenMode.none => null,
      },
      _ => null,
    };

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
                child: SafeArea(bottom: false, child: child),
              ),
      ),
    );
  }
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
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      countdown != null ? S.of(context).upNextCountdown(countdown) : S.of(context).upNext,
                      textAlign: TextAlign.center,
                      style: AppText.body.copyWith(color: t.accentText),
                    ),
                    const SizedBox(height: AppTokens.space4),
                    Flexible(
                      child: VideoCardView(
                        card: state.endScreenCard,
                        flexible: true,
                        titleStyle: AppText.heading.copyWith(color: t.ink),
                      ),
                    ),
                  ],
                ),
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
    final card = ref.watch(siteStateControllerProvider.select((s) => s.focusCard ?? s.endScreenCard));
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
                  Text(S.of(context).chooseNextVideo, style: AppText.body.copyWith(color: t.inkMuted)),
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
              child: Center(
                child: VideoCardView(
                  card: card,
                  flexible: true,
                  titleStyle: AppText.heading.copyWith(color: t.ink),
                ),
              ),
            ),
            // Back to YouTube home, or watch the video that just ended again.
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ZpIconButton(
                  variant: ZpIconButtonVariant.tonal,
                  semanticLabel: S.of(context).youtubeHome,
                  onPressed: controller.goHome,
                  child: const Icon(Icons.home_rounded, size: 28),
                ),
                const SizedBox(width: AppTokens.space4),
                ZpIconButton(
                  variant: ZpIconButtonVariant.tonal,
                  semanticLabel: S.of(context).watchAgain,
                  onPressed: controller.replay,
                  child: const Icon(Icons.replay_rounded, size: 28),
                ),
              ],
            ),
            const SizedBox(height: AppTokens.space3),
            SizedBox(
              height: 96,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: ZpDirButton(
                      icon: Icons.chevron_left_rounded,
                      semanticLabel: S.of(context).previousVideo,
                      onPressed: () => controller.nav(NavDirection.left),
                    ),
                  ),
                  const SizedBox(width: AppTokens.space3),
                  Expanded(
                    child: ZpDirButton(
                      icon: Icons.chevron_right_rounded,
                      semanticLabel: S.of(context).nextVideo,
                      onPressed: () => controller.nav(NavDirection.right),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppTokens.space3),
            SizedBox(
              height: 96,
              width: double.infinity,
              child: ZpDirButton(label: S.of(context).play, filled: true, onPressed: controller.navSelect),
            ),
          ],
        ),
      ),
    );
  }
}
