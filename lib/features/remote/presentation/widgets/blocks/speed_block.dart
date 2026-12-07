import 'dart:async';

import 'package:zappit/core/barrel_files/riverpod_core.dart';
import 'package:zappit/core/barrel_files/ui_core.dart';
import 'package:zappit/core/utils/app_notice.dart';
import 'package:zappit/features/purchase/pro_preview.dart';
import 'package:zappit/features/remote/controllers/playback_controller.dart';
import 'package:zappit/features/remote/controllers/playback_math.dart';
import 'package:zappit/features/remote/controllers/remote_controller.dart';
import 'package:zappit/shared/widgets/ds/ds.dart';
import 'package:zappit/core/barrel_files/localization.dart';

/// Playback speed presets, with a temporary button for an off-preset rate and
/// a countdown under a Pro preset during the free 5 s trial.
class SpeedBlock extends ConsumerStatefulWidget {
  const SpeedBlock({super.key});

  @override
  ConsumerState<SpeedBlock> createState() => _SpeedBlockState();
}

class _SpeedBlockState extends ConsumerState<SpeedBlock> {
  Timer? _ticker;
  DateTime? _trialStarted;

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  void _ensureTicker(int? trialEndsAt) {
    final running = trialEndsAt != null && trialEndsAt > DateTime.now().millisecondsSinceEpoch;
    if (running && _ticker == null) {
      _ticker = Timer.periodic(const Duration(milliseconds: 250), (_) {
        if (mounted) setState(() {});
      });
    } else if (!running) {
      _ticker?.cancel();
      _ticker = null;
    }
  }

  @override
  Widget build(BuildContext context) {
    // As labelled: the browser plays 0.75× at 0.7 and 0.5× at 0.4.
    final rate = PlaybackMath.shownRate(ref.watch(playbackControllerProvider.select((v) => v.rate)));
    final trialEndsAt = ref.watch(playbackControllerProvider.select((v) => v.snapshot?.speedTrialEndsAt));
    final isPro = ref.watch(proAccessProvider);
    final hasData = ref.watch(playbackControllerProvider.select((v) => v.hasData));
    final isPhoto = ref.watch(playbackControllerProvider.select((v) => v.isPhoto));
    _ensureTicker(trialEndsAt);
    ref.listen(playbackControllerProvider.select((v) => v.snapshot?.speedTrialEndsAt), (previous, next) {
      if (previous == null && next != null) {
        // Timed with the phone clock: the browser's clock may differ.
        _trialStarted = DateTime.now();
      } else if (previous != null && next == null) {
        final started = _trialStarted;
        _trialStarted = null;
        // Ran out, not cut short by picking another speed.
        final expired = started != null &&
            DateTime.now().difference(started) >= const Duration(seconds: RemoteController.proTrialSeconds - 1);
        if (expired && !ref.read(proAccessProvider)) {
          AppNotice.snack(S.of(context).speedTrialOver(RemoteController.proTrialSeconds));
        }
      }
    });

    final selected = PlaybackMath.matchingPreset(rate) ?? (rate * 100).round() / 100;
    final now = DateTime.now().millisecondsSinceEpoch;
    final trialLeft = trialEndsAt == null ? 0 : ((trialEndsAt - now) / 1000).ceil();

    final segments = [
      for (final value in PlaybackMath.speedButtons(rate))
        ZpSegment<double>(
          value: value,
          label: PlaybackMath.speedLabel(value),
          dimmed: !isPro && !PlaybackMath.isFreeSpeed(value) && PlaybackMath.matchingPreset(value) != null,
          caption: trialLeft > 0 && value == selected ? S.of(context).secondsShort(trialLeft) : null,
        ),
    ];

    final control = ZpSegmentedControl<double>(
      segments: segments,
      selected: selected,
      height: context.isTablet ? AppTokens.targetMin + ZpCluster.tabletExtra * 2 : AppTokens.targetMin,
      onChanged: hasData && !isPhoto
          ? (value) {
              if (value == selected && PlaybackMath.matchingPreset(value) == null) return;
              ref.read(remoteControllerProvider).setSpeed(value);
            }
          : null,
    );
    if (!isPhoto) return control;
    // Photo post: greyed out, and a tap says why.
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => AppNotice.snack(S.of(context).notAvailableForPhotos),
      child: Opacity(opacity: 0.38, child: control),
    );
  }
}
