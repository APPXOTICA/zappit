import 'package:flutter/material.dart';
import 'package:zappit/features/onboarding/presentation/widgets/ob_stage.dart';
import 'package:zappit/features/purchase/presentation/widgets/pro_anim_common.dart';

/// `pa1` · dedicated controllers: Skip Ad skips the ad, then a tap on a
/// chapter jumps the video to it.
class ProAnimControllers extends StatelessWidget {
  const ProAnimControllers({super.key, required this.label});

  final String label;

  static const _touch = <PaTap>[
    (0, 18, 56, 1, 0),
    (12, 18, 56, 1, 0),
    (18, 13.6, 48.2, 1, 1),
    (25, 13.6, 48.2, 1, 1),
    (27, 13.6, 48.2, .8, 1),
    (29, 13.6, 48.2, 1, 1),
    (36, 18, 40, 1, 0),
    (44, 18, 40, 1, 0),
    (50, 13.6, 17.2, 1, 1),
    (56, 13.6, 17.2, 1, 1),
    (58, 13.6, 17.2, .8, 1),
    (60, 13.6, 17.2, 1, 1),
    (67, 18, 24, 1, 0),
    (100, 18, 24, 1, 0),
  ];
  static const _ripple = <PaTap>[
    (0, 13.6, 48.2, 1, 0),
    (26, 13.6, 48.2, 1, 0),
    (27, 13.6, 48.2, 1, .9),
    (34, 13.6, 48.2, 1.8, 0),
    (57, 13.6, 48.2, 1.8, 0),
    (57.1, 13.6, 17.2, 1, 0),
    (58, 13.6, 17.2, 1, .9),
    (65, 13.6, 17.2, 1.8, 0),
    (100, 13.6, 17.2, 1.8, 0),
  ];

  static const _skipSvg =
      '<svg viewBox="0 0 24 24"><path d="M5 6.2v11.6a.8.8 0 0 0 1.24.67L14.5 13v4.8a.8.8 0 0 0 1.24.67l.26-.17V6.2a.8.8 0 0 0-1.24-.67L14.5 5.7V11L6.24 5.53A.8.8 0 0 0 5 6.2zM17 5h2v14h-2z"/></svg>';

  @override
  Widget build(BuildContext context) {
    return PaStage(
      label: label,
      stillAt: 45,
      player: (p, cq) {
        final ad = kv(p, const [(0, 1), (27, 1), (31, 0), (95, 0), (99, 1), (100, 1)]);
        return [
          ...paNight(cq),
          if (ad > 0)
            Positioned.fill(
              child: Opacity(
                opacity: ad.clamp(0, 1),
                child: DecoratedBox(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFFF59E0B), Color(0xFFB45309)]),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        left: 1.4 * cq,
                        top: 1.4 * cq,
                        height: 2.8 * cq,
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: cq),
                          alignment: Alignment.center,
                          decoration: BoxDecoration(color: PaColors.yellow, borderRadius: BorderRadius.circular(0.6 * cq)),
                          child: Text(
                            'Ad',
                            style: obText(cq, 1.7, color: PaColors.dark, weight: FontWeight.w700, height: 1),
                          ),
                        ),
                      ),
                      Center(
                        child: Container(
                          width: 12 * cq,
                          height: 6 * cq,
                          decoration: BoxDecoration(color: const Color(0x59FFFFFF), borderRadius: BorderRadius.circular(cq)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          paProg(cq, [
            // The video's play head, then the ad's (yellow, on top).
            paFill(
              end: kv(p, const [(0, .18), (29, .18), (31, .22), (58, .22), (60, .58), (92, .58), (95, .58), (100, .58)]),
              opacity: kv(p, const [(0, 0), (29, 0), (31, 1), (58, 1), (60, 1), (92, 1), (95, 0), (100, 0)]),
              color: Colors.white,
            ),
            paFill(
              end: kv(p, const [(0, 0), (27, .62), (29, .62), (95, .62), (96, 0), (100, 0)]),
              opacity: kv(p, const [(0, 1), (27, 1), (29, 0), (95, 0), (96, 1), (100, 1)]),
              color: PaColors.yellow,
            ),
          ]),
        ];
      },
      phone: (p, cq) {
        // The current chapter's highlight moves from the first row to the second.
        final curA = kv(p, const [(0, 1), (59, 1), (60, 0), (95, 0), (98, 1), (100, 1)]);
        final curB = 1 - curA;
        final skipO = kv(p, const [(0, 1), (26, 1), (29, 1), (33, 0), (95, 0), (99, 1), (100, 1)]);
        final skipS = kv(p, const [(0, 1), (26, 1), (27.5, .92), (29, 1), (100, 1)]);
        final skipY = kv(p, const [(0, 0), (29, 0), (33, 6), (95, 6), (99, 0), (100, 0)]);
        return [
          paLabel(cq, 'Chapters', top: 4.5),
          Positioned(
            left: 1.6 * cq,
            right: 1.6 * cq,
            top: 7.5 * cq,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(1.6 * cq),
              child: ColoredBox(
                color: PaColors.panel,
                child: Column(children: [_row(cq, curA, first: true), _row(cq, curB), _row(cq, 0), _row(cq, 0)]),
              ),
            ),
          ),
          if (skipO > 0)
            Positioned(
              left: 1.6 * cq,
              right: 1.6 * cq,
              top: 45 * cq,
              height: 6.5 * cq,
              child: Opacity(
                opacity: skipO.clamp(0, 1),
                child: Transform.translate(
                  offset: Offset(0, skipY * cq),
                  child: Transform.scale(
                    scale: skipS,
                    child: Container(
                      decoration: BoxDecoration(color: PaColors.yellow, borderRadius: BorderRadius.circular(1.6 * cq)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        spacing: 0.8 * cq,
                        children: [
                          Text(
                            'Skip Ad',
                            style: obText(cq, 2.2, color: PaColors.dark, weight: FontWeight.w700, height: 1),
                          ),
                          paSvg(_skipSvg, 2.6 * cq, PaColors.dark),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          paRipple(p, cq, _ripple),
          paTouch(p, cq, _touch),
        ];
      },
    );
  }

  /// A chapter row (`.pa-row`): title and time bars, blue by [current].
  static Widget _row(double cq, double current, {bool first = false}) {
    Widget bar(double width, double height, Color base, Color cur) => FractionallySizedBox(
      widthFactor: width,
      alignment: Alignment.centerLeft,
      child: Container(
        height: height * cq,
        decoration: BoxDecoration(color: Color.lerp(base, cur, current), borderRadius: BorderRadius.circular(cq)),
      ),
    );
    return Container(
      height: 6.4 * cq,
      padding: EdgeInsets.symmetric(horizontal: 1.6 * cq),
      decoration: BoxDecoration(
        border: first ? null : const Border(top: BorderSide(color: Color(0xFF24242E), width: 1)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 0.6 * cq,
        children: [bar(.7, 1.1, const Color(0xFF5C5C68), PaColors.blueLight), bar(.36, .9, const Color(0xFF34343F), const Color(0xFF2B4A80))],
      ),
    );
  }
}
