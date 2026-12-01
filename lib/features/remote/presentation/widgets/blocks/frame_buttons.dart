import 'dart:async';

import 'package:flutter/services.dart';
import 'package:zappit/core/barrel_files/riverpod_core.dart';
import 'package:zappit/core/barrel_files/ui_core.dart';
import 'package:zappit/core/utils/haptic_utils.dart';
import 'package:zappit/features/remote/controllers/playback_controller.dart';
import 'package:zappit/features/remote/controllers/remote_controller.dart';
import 'package:zappit/shared/widgets/ds/ds.dart';
import 'package:zappit/core/barrel_files/localization.dart';

/// Previous / next frame buttons (paused): what free users get in place of
/// the Pro [FrameDial]. On purpose a step below it: one frame per tap, sent
/// at once (no gathering, no ack), no press-and-hold repeat. A tap past the
/// end (or the start) of the video sends nothing and gives the error haptic.
class FrameButtons extends ConsumerWidget {
  const FrameButtons({super.key, required this.width});

  final double width;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.tokens;
    final paused = ref.watch(playbackControllerProvider.select((v) => v.paused));
    final hasData = ref.watch(playbackControllerProvider.select((v) => v.hasData));
    final isAd = ref.watch(playbackControllerProvider.select((v) => v.isAd));
    final hasDuration = ref.watch(playbackControllerProvider.select((v) => v.hasDuration));
    final enabled = paused && hasData && hasDuration && !isAd;
    final s = S.of(context);

    void step(int frames) {
      final remote = ref.read(remoteControllerProvider);
      if (remote.framesLeft(forward: frames > 0) < 1) {
        unawaited(HapticUtils.hapticFeedback(HapticType.error));
        return;
      }
      unawaited(HapticFeedback.selectionClick());
      remote.stepFrameNow(frames);
    }

    return AnimatedOpacity(
      opacity: enabled ? 1 : 0.35,
      duration: const Duration(milliseconds: 200),
      child: Container(
        width: width,
        height: 44,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppTokens.radiusFull),
          border: Border.all(color: t.hairlineStrong),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppTokens.radiusFull),
          child: Row(
            children: [
              Expanded(child: _FrameButton(label: s.previousFrame, icon: Icons.chevron_left_rounded, onTap: enabled ? () => step(-1) : null)),
              Container(width: 1, height: 22, color: t.hairlineStrong),
              Expanded(child: _FrameButton(label: s.nextFrame, icon: Icons.chevron_right_rounded, onTap: enabled ? () => step(1) : null)),
            ],
          ),
        ),
      ),
    );
  }
}

/// One half of the pill. Fires on touch-down, not on release, so a tap lands
/// as early as possible.
class _FrameButton extends StatefulWidget {
  const _FrameButton({required this.label, required this.icon, required this.onTap});

  final String label;
  final IconData icon;
  final VoidCallback? onTap;

  @override
  State<_FrameButton> createState() => _FrameButtonState();
}

class _FrameButtonState extends State<_FrameButton> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final onTap = widget.onTap;
    return Semantics(
      label: widget.label,
      button: true,
      enabled: onTap != null,
      onTap: onTap,
      child: ExcludeSemantics(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: onTap == null
              ? null
              : (_) {
                  setState(() => _pressed = true);
                  onTap();
                },
          onTapUp: (_) => setState(() => _pressed = false),
          onTapCancel: () => setState(() => _pressed = false),
          child: ColoredBox(
            color: _pressed ? t.accent.withValues(alpha: 0.18) : const Color(0x00000000),
            child: Center(child: Icon(widget.icon, size: 30, color: t.ink)),
          ),
        ),
      ),
    );
  }
}
