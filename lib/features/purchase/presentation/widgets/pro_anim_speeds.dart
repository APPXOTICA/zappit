import 'package:flutter/material.dart';
import 'package:zappit/features/onboarding/presentation/widgets/ob_stage.dart';
import 'package:zappit/features/purchase/presentation/widgets/pro_anim_common.dart';

/// `pa2` · all playback speeds: 2× then 0.5×; the road on the laptop speeds
/// up and slows down, the badge and the selected chip follow.
class ProAnimSpeeds extends StatelessWidget {
  const ProAnimSpeeds({super.key, required this.label});

  final String label;

  static const _chips = ['0.5×', '0.75×', '1×', '1.25×', '1.5×', '2×', '3×'];

  static const _touch = <PaTap>[
    (0, 18, 48, 1, 0),
    (5, 18, 48, 1, 0),
    (10, 10.49, 35, 1, 1),
    (13, 10.49, 35, 1, 1),
    (14.5, 10.49, 35, .8, 1),
    (16, 10.49, 35, 1, 1),
    (22, 14, 46, 1, 0),
    (42, 14, 46, 1, 0),
    (48, 4.26, 28.7, 1, 1),
    (53, 4.26, 28.7, 1, 1),
    (54.5, 4.26, 28.7, .8, 1),
    (56, 4.26, 28.7, 1, 1),
    (62, 10, 44, 1, 0),
    (80, 10, 44, 1, 0),
    (85, 16.71, 28.7, 1, 1),
    (88, 16.71, 28.7, 1, 1),
    (89.5, 16.71, 28.7, .8, 1),
    (91, 16.71, 28.7, 1, 1),
    (97, 18, 48, 1, 0),
    (100, 18, 48, 1, 0),
  ];

  /// Opacity of 1×, 2× and 0.5× (`pa2-t1..t3`).
  static List<double> _words(double p) => [
    kv(p, const [(0, 1), (14, 1), (15, 0), (89, 0), (90, 1), (100, 1)]),
    kv(p, const [(0, 0), (14, 0), (15, 1), (54, 1), (55, 0), (100, 0)]),
    kv(p, const [(0, 0), (54, 0), (55, 1), (89, 1), (90, 0), (100, 0)]),
  ];

  @override
  Widget build(BuildContext context) {
    const words = ['1×', '2×', '0.5×'];
    return PaStage(
      label: label,
      stillAt: 35,
      player: (p, cq) {
        final o = _words(p);
        return [
          ...paNight(cq, roadShift: kv(p, const [(0, 0), (15, -4.41), (55, -27.92), (90, -33.06), (100, -36)], curve: Curves.linear)),
          paTag(cq, [for (var i = 0; i < 3; i++) (words[i], o[i])]),
        ];
      },
      phone: (p, cq) {
        final o = _words(p);
        // Chip grid: 4 columns of 5.325 cq, gap .9; rows 5.4 high.
        const col = 5.325;
        const gap = 0.9;
        final selX = kv(p, const [(0, 12.45), (14, 12.45), (15, 6.225), (54, 6.225), (55, 0), (89, 0), (90, 12.45), (100, 12.45)]);
        final selY = kv(p, const [(0, 0), (14, 0), (15, 6.3), (54, 6.3), (55, 0), (100, 0)]);
        return [
          paLabel(cq, 'Speed', top: 5),
          Positioned(
            left: 0,
            right: 0,
            top: 9 * cq,
            height: 9 * cq,
            child: Stack(
              alignment: Alignment.center,
              children: [
                for (var i = 0; i < 3; i++)
                  if (o[i] > 0)
                    Opacity(
                      opacity: o[i].clamp(0, 1),
                      child: Text(
                        words[i],
                        style: obText(cq, 6.4, color: PaColors.ink, weight: FontWeight.w700, height: 1),
                      ),
                    ),
              ],
            ),
          ),
          for (var i = 0; i < _chips.length; i++)
            Positioned(
              left: (1.6 + (i % 4) * (col + gap)) * cq,
              top: (26 + (i ~/ 4) * (5.4 + gap)) * cq,
              width: col * cq,
              height: 5.4 * cq,
              child: Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(color: PaColors.button, borderRadius: BorderRadius.circular(1.2 * cq)),
                child: Text(
                  _chips[i],
                  maxLines: 1,
                  softWrap: false,
                  style: obText(cq, 1.7, color: PaColors.chipInk, weight: FontWeight.w600, height: 1),
                ),
              ),
            ),
          Positioned(
            left: (1.6 + selX) * cq,
            top: (26 + selY) * cq,
            width: col * cq,
            height: 5.4 * cq,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: const Color(0x2E3B82F6),
                borderRadius: BorderRadius.circular(1.2 * cq),
                border: Border.all(color: PaColors.blue, width: 0.45 * cq),
              ),
            ),
          ),
          paTouch(p, cq, _touch),
        ];
      },
    );
  }
}
