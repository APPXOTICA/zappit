import 'package:zappit/core/barrel_files/localization.dart';
import 'package:zappit/core/barrel_files/ui_core.dart';
import 'package:zappit/features/purchase/presentation/widgets/pro_anim_ab_loop.dart';
import 'package:zappit/features/purchase/presentation/widgets/pro_anim_controllers.dart';
import 'package:zappit/features/purchase/presentation/widgets/pro_anim_frame_dial.dart';
import 'package:zappit/features/purchase/presentation/widgets/pro_anim_full_loop.dart';
import 'package:zappit/features/purchase/presentation/widgets/pro_anim_speeds.dart';
import 'package:zappit/features/purchase/presentation/widgets/pro_anim_voice_boost.dart';
import 'package:zappit/shared/widgets/ds/ds.dart';

/// The Pro benefits listed on the Pro page, in order. Each has an animation,
/// a title and a short description (design `F-IAP-*`, `zappit-pro-anim.css`).
/// The free limits in the descriptions are [PlaybackMath.freeSpeeds],
/// [RemoteController.voiceBoostTrialSeconds], [RemoteController.freeLoopCount]
/// and [UserSettings.freeAbLoopCount] (test: `pro_benefit_test.dart`).
enum ProBenefit {
  dedicatedControllers,
  allSpeeds,
  frameDial,
  voiceBoost,
  fullLoop,
  abLoop;

  String title(S s) => switch (this) {
    dedicatedControllers => s.proFeatureDedicatedControllers,
    allSpeeds => s.proFeatureAllSpeeds,
    frameDial => s.proFeatureFrameDial,
    voiceBoost => s.proFeatureVoiceBoost,
    fullLoop => s.proFeatureFullLoop,
    abLoop => s.proFeatureAbLoop,
  };

  String body(S s) => switch (this) {
    dedicatedControllers => s.proFeatureDedicatedControllersBody,
    allSpeeds => s.proFeatureAllSpeedsBody,
    frameDial => s.proFeatureFrameDialBody,
    voiceBoost => s.proFeatureVoiceBoostBody,
    fullLoop => s.proFeatureFullLoopBody,
    abLoop => s.proFeatureAbLoopBody,
  };

  Widget animation(S s) => switch (this) {
    dedicatedControllers => ProAnimControllers(label: s.proAnimDedicatedControllersLabel),
    allSpeeds => ProAnimSpeeds(label: s.proAnimAllSpeedsLabel),
    frameDial => ProAnimFrameDial(label: s.proAnimFrameDialLabel),
    voiceBoost => ProAnimVoiceBoost(label: s.proAnimVoiceBoostLabel),
    fullLoop => ProAnimFullLoop(label: s.proAnimFullLoopLabel),
    abLoop => ProAnimAbLoop(label: s.proAnimAbLoopLabel),
  };
}

/// A benefit's animation, title and description: the phone's benefit page
/// and the fold's right pane. [gap] is the space under the animation.
class ProBenefitDetail extends StatelessWidget {
  const ProBenefitDetail({super.key, required this.benefit, this.gap = AppTokens.space6});

  final ProBenefit benefit;
  final double gap;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final s = S.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Keyed: a new benefit is a new animation (its controller starts over;
        // the old one is disposed).
        KeyedSubtree(key: ValueKey(benefit), child: benefit.animation(s)),
        SizedBox(height: gap),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppTokens.space4),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            spacing: AppTokens.space2,
            children: [
              Text(
                benefit.title(s),
                textAlign: TextAlign.center,
                style: AppText.heading.copyWith(fontSize: 20, height: 26 / 20, fontWeight: FontWeight.w600, color: t.ink),
              ),
              Text(
                benefit.body(s),
                textAlign: TextAlign.center,
                style: AppText.body.copyWith(fontSize: 15, height: 22 / 15, color: t.inkMuted),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Phone and tablet portrait: a benefit on its own page, pushed from the Pro
/// page (back returns to it; nothing to buy here).
class ProBenefitPage extends StatelessWidget {
  const ProBenefitPage({super.key, required this.benefit});

  final ProBenefit benefit;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Scaffold(
      backgroundColor: ZpAppIcon.background,
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.all(AppTokens.space2),
                child: IconButton(
                  tooltip: S.of(context).back,
                  onPressed: () => Navigator.of(context).maybePop(),
                  icon: Icon(Icons.chevron_left_rounded, color: t.ink, size: 32),
                ),
              ),
            ),
            Expanded(
              child: LayoutBuilder(
                builder: (context, box) => SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: AppTokens.space4),
                  child: ConstrainedBox(
                    // Vertically centred when it fits; scrolls with large text.
                    constraints: BoxConstraints(minHeight: box.maxHeight),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: AppTokens.contentMaxWidth),
                        child: ProBenefitDetail(benefit: benefit),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            // Same height as the back row: the content sits in the screen's middle.
            const SizedBox(height: 64),
          ],
        ),
      ),
    );
  }
}
