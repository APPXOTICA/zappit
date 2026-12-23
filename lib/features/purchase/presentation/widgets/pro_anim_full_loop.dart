import 'package:flutter/material.dart';
import 'package:zappit/features/purchase/presentation/widgets/pro_anim_common.dart';

/// `pa5` · full video loop: with Loop on, the video starts over every time it
/// ends; the loop icon flashes and the count goes 1 → 4 (past the free 3).
class ProAnimFullLoop extends StatelessWidget {
  const ProAnimFullLoop({super.key, required this.label});

  final String label;

  static const _touch = <PaTap>[
    (0, 26, 44, 1, 0),
    (2, 22.4, 34.5, 1, 1),
    (4.5, 22.4, 34.5, .8, 1),
    (6, 22.4, 34.5, 1, 1),
    (12, 26, 44, 1, 0),
    (100, 26, 44, 1, 0),
  ];

  static const _replaySvg =
      '<svg viewBox="0 0 24 24" fill="none" stroke="#000" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><path d="M4 12a8 8 0 1 0 2.4-5.7"/><path d="M4 4v4.5h4.5"/></svg>';
  static const _pauseSvg =
      '<svg viewBox="0 0 24 24"><rect x="6.5" y="5" width="3.6" height="14" rx="1.2"/><rect x="13.9" y="5" width="3.6" height="14" rx="1.2"/></svg>';

  /// Play head (`pa5-prog`, linear): ends at 10, 35, 60 and 85%.
  static double _head(double p) =>
      kv(p, const [(0, .7), (10, 1), (10.01, 0), (35, 1), (35.01, 0), (60, 1), (60.01, 0), (85, 1), (85.01, 0), (95, .4), (100, .7)], curve: Curves.linear);

  @override
  Widget build(BuildContext context) {
    return PaStage(
      label: label,
      stillAt: 62,
      player: (p, cq) {
        final flash = kv(p, const [
          (0, 0),
          (9, 0),
          (11, 1),
          (14, 1),
          (17, 0),
          (34, 0),
          (36, 1),
          (39, 1),
          (42, 0),
          (59, 0),
          (61, 1),
          (64, 1),
          (67, 0),
          (84, 0),
          (86, 1),
          (89, 1),
          (92, 0),
          (100, 0),
        ]);
        final counts = [
          kv(p, const [(0, 0), (10, 0), (10.01, 1), (35, 1), (35.01, 0), (100, 0)]),
          kv(p, const [(0, 0), (35, 0), (35.01, 1), (60, 1), (60.01, 0), (100, 0)]),
          kv(p, const [(0, 0), (60, 0), (60.01, 1), (85, 1), (85.01, 0), (100, 0)]),
          kv(p, const [(0, 0), (85, 0), (85.01, 1), (96, 1), (98, 0), (100, 0)]),
        ];
        return [
          ...paNight(cq),
          if (flash > 0)
            Positioned(
              left: (paPlayerW / 2 - 4.5) * cq,
              top: (paPlayerH * .42 - 4.5) * cq,
              width: 9 * cq,
              height: 9 * cq,
              child: Opacity(
                opacity: flash.clamp(0, 1),
                child: Container(
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(color: Color(0xB80D0D11), shape: BoxShape.circle),
                  child: paSvg(paLoopSvg, 4.8 * cq, PaColors.ink),
                ),
              ),
            ),
          paTag(
            cq,
            [for (var i = 0; i < 4; i++) ('↻ ${i + 1}', counts[i])],
            minWidth: 8,
            opacity: kv(p, const [(0, 0), (10, 0), (10.01, 1), (96, 1), (98, 0), (100, 0)]),
          ),
          paProg(cq, [paFill(end: _head(p), color: Colors.white)]),
        ];
      },
      phone: (p, cq) {
        final bg = kc(p, const [
          (0, PaColors.button),
          (3, PaColors.button),
          (6, PaColors.blueSoft),
          (96, PaColors.blueSoft),
          (98, PaColors.button),
          (100, PaColors.button),
        ]);
        final ink = kc(p, const [
          (0, PaColors.buttonInk),
          (3, PaColors.buttonInk),
          (6, PaColors.blueLight),
          (96, PaColors.blueLight),
          (98, PaColors.buttonInk),
          (100, PaColors.buttonInk),
        ]);
        final s = kv(p, const [(0, 1), (3, 1), (4.5, .86), (6, 1), (100, 1)]);
        Widget button(String svg, {double size = 6.4, double icon = 3.4, Color color = PaColors.button, Color iconColor = PaColors.buttonInk}) => Container(
          width: size * cq,
          height: size * cq,
          alignment: Alignment.center,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          child: paSvg(svg, icon * cq, iconColor),
        );
        return [
          Positioned(
            left: 1.6 * cq,
            right: 1.6 * cq,
            top: 22 * cq,
            height: 0.7 * cq,
            child: Stack(
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(color: PaColors.track, borderRadius: BorderRadius.circular(cq)),
                  child: const SizedBox.expand(),
                ),
                paFill(end: _head(p), color: PaColors.blueLight),
              ],
            ),
          ),
          Positioned(
            left: 1.6 * cq,
            right: 1.6 * cq,
            top: 30 * cq,
            height: 9 * cq,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                button(_replaySvg),
                button(_pauseSvg, size: 9, icon: 4.4, color: PaColors.blue, iconColor: Colors.white),
                Transform.scale(
                  scale: s,
                  child: button(paLoopSvg, color: bg, iconColor: ink),
                ),
              ],
            ),
          ),
          paTouch(p, cq, _touch),
        ];
      },
    );
  }
}
