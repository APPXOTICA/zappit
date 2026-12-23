import 'package:flutter/material.dart';
import 'package:zappit/features/onboarding/presentation/widgets/ob_stage.dart';
import 'package:zappit/features/purchase/presentation/widgets/pro_anim_common.dart';

/// `pa4` · Voice Boost: turned on, the voice gets louder and the music behind
/// it quieter, and it stays on ("Voice Boost on"); turned off at the end.
class ProAnimVoiceBoost extends StatelessWidget {
  const ProAnimVoiceBoost({super.key, required this.label});

  final String label;

  static const _touch = <PaTap>[
    (0, 26, 46, 1, 0),
    (10, 26, 46, 1, 0),
    (16, 21, 34.5, 1, 1),
    (21, 21, 34.5, 1, 1),
    (22.5, 21, 34.5, .8, 1),
    (24, 21, 34.5, 1, 1),
    (30, 26, 46, 1, 0),
    (76, 26, 46, 1, 0),
    (82, 21, 34.5, 1, 1),
    (85, 21, 34.5, 1, 1),
    (86.5, 21, 34.5, .8, 1),
    (88, 21, 34.5, 1, 1),
    (94, 26, 46, 1, 0),
    (100, 26, 46, 1, 0),
  ];
  static const _ripple = <PaTap>[(0, 21, 34.5, 1, 0), (22, 21, 34.5, 1, 0), (23, 21, 34.5, 1.03, .9), (30, 21, 34.5, 1.8, 0), (100, 21, 34.5, 1.8, 0)];

  static const _noteSvg = '<svg viewBox="0 0 24 24"><path d="M10 3v10.6A3.5 3.5 0 1 0 12 17V7h6V3z"/></svg>';
  static const _voiceSvg =
      '<svg viewBox="0 0 24 24"><circle cx="8" cy="8" r="3.2"/><path d="M2.5 19.5c.6-3.2 2.9-5 5.5-5s4.9 1.8 5.5 5z"/><path d="M15.5 6.5a5 5 0 0 1 0 7M18.5 4a8.5 8.5 0 0 1 0 12" fill="none" stroke="#000" stroke-width="2" stroke-linecap="round"/></svg>';

  /// Voice bar delays (s). CSS bounces them every .8 s; .75 s here so that
  /// eight bounces fit the 6-second loop without a jump.
  static const _delays = [0.0, .2, .5, .35, .65];
  static const _barPeriod = 0.75;

  @override
  Widget build(BuildContext context) {
    return PaStage(
      label: label,
      stillAt: 50,
      player: (p, cq) {
        final vs = kv(p, const [(0, .55), (22, .55), (26, 1.15), (86, 1.15), (90, .55), (100, .55)]);
        final vo = kv(p, const [(0, .45), (22, .45), (26, 1), (86, 1), (90, .45), (100, .45)]);
        final mo = kv(p, const [(0, 1), (22, 1), (26, .25), (86, .25), (90, 1), (100, 1)]);
        final ms = kv(p, const [(0, 1), (22, 1), (26, .8), (86, .8), (90, 1), (100, 1)]);
        final seconds = p / 100 * 6;
        return [
          const Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF2A2340), Color(0xFF1A1530)]),
              ),
            ),
          ),
          Positioned(
            left: 10 * cq,
            top: 6 * cq,
            width: 7 * cq,
            height: 7 * cq,
            child: const DecoratedBox(
              decoration: BoxDecoration(color: Color(0xFFC9A27E), shape: BoxShape.circle),
            ),
          ),
          Positioned(
            left: 6 * cq,
            top: 14 * cq,
            width: 15 * cq,
            height: 14 * cq,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: const Color(0xFF4C3F78),
                borderRadius: BorderRadius.vertical(top: Radius.circular(7 * cq)),
              ),
            ),
          ),
          // `.pa-voice`: the voice's bars, scaled from their left edge.
          Positioned(
            left: 21 * cq,
            top: 6.5 * cq,
            height: 7 * cq,
            child: Opacity(
              opacity: vo.clamp(0, 1),
              child: Transform.scale(
                scale: vs,
                alignment: Alignment.centerLeft,
                child: Row(
                  spacing: 0.7 * cq,
                  children: [
                    for (final d in _delays)
                      Transform.scale(
                        scaleY: _bar(seconds + d),
                        child: Container(
                          width: 0.9 * cq,
                          decoration: BoxDecoration(color: PaColors.ink, borderRadius: BorderRadius.circular(cq)),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            right: 3 * cq,
            top: 9 * cq,
            child: Opacity(
              opacity: mo.clamp(0, 1),
              child: Transform.scale(
                scale: ms,
                child: Row(spacing: 1.6 * cq, children: [for (var i = 0; i < 2; i++) paSvg(_noteSvg, 3.6 * cq, const Color(0xFFA78BFA))]),
              ),
            ),
          ),
        ];
      },
      phone: (p, cq) {
        final pillO = kv(p, const [(0, 0), (23, 0), (27, 1), (85, 1), (88, 0), (100, 0)]);
        final pillY = kv(p, const [(0, -1), (23, -1), (27, 0), (85, 0), (88, -1), (100, -1)]);
        const off = PaColors.button;
        const offInk = PaColors.buttonInk;
        final bg = kc(p, const [(0, off), (21, off), (24, PaColors.blue), (85, PaColors.blue), (88, off), (100, off)]);
        final ink = kc(p, const [(0, offInk), (21, offInk), (24, Colors.white), (85, Colors.white), (88, offInk), (100, offInk)]);
        final bs = kv(p, const [(0, 1), (21, 1), (22.5, .88), (24, 1), (85, 1), (86.5, .88), (88, 1), (100, 1)]);
        return [
          if (pillO > 0)
            Positioned(
              left: 0,
              right: 0,
              top: (8 + pillY) * cq,
              child: Opacity(
                opacity: pillO.clamp(0, 1),
                child: Center(
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 1.6 * cq, vertical: 0.8 * cq),
                    decoration: BoxDecoration(color: PaColors.blueSoft, borderRadius: BorderRadius.circular(3 * cq)),
                    child: Text(
                      'Voice Boost on',
                      maxLines: 1,
                      softWrap: false,
                      style: obText(cq, 1.7, color: const Color(0xFF93C5FD), weight: FontWeight.w600, height: 1),
                    ),
                  ),
                ),
              ),
            ),
          paLabel(cq, 'Volume', top: 25),
          Positioned(
            left: 1.6 * cq,
            right: 1.6 * cq,
            top: 30 * cq,
            height: 9 * cq,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 1.4 * cq),
              decoration: BoxDecoration(color: PaColors.panel, borderRadius: BorderRadius.circular(1.6 * cq)),
              child: Row(
                spacing: 1.2 * cq,
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 0.8 * cq,
                      child: Stack(
                        children: [
                          DecoratedBox(
                            decoration: BoxDecoration(color: PaColors.track, borderRadius: BorderRadius.circular(cq)),
                            child: const SizedBox.expand(),
                          ),
                          paFill(end: .62, color: PaColors.ink),
                        ],
                      ),
                    ),
                  ),
                  Transform.scale(
                    scale: bs,
                    child: Container(
                      width: 6.4 * cq,
                      height: 6.4 * cq,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
                      child: paSvg(_voiceSvg, 3.6 * cq, ink),
                    ),
                  ),
                ],
              ),
            ),
          ),
          paRipple(p, cq, _ripple),
          paTouch(p, cq, _touch),
        ];
      },
    );
  }

  /// `pa4-bar`: .35 → 1 → .35 over one period, ease-in-out each half.
  static double _bar(double seconds) {
    final phase = (seconds / _barPeriod) % 1;
    final half = phase < .5 ? phase * 2 : (1 - phase) * 2;
    return .35 + .65 * Curves.easeInOut.transform(half);
  }
}
