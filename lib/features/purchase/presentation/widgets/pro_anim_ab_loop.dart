import 'package:flutter/material.dart';
import 'package:zappit/features/onboarding/presentation/widgets/ob_stage.dart';
import 'package:zappit/features/purchase/presentation/widgets/pro_anim_common.dart';

/// `pa6` · A-B loop (7-second loop): tap A, tap B, then the part between them
/// repeats; the count goes 1 → 4 (past the free 3).
class ProAnimAbLoop extends StatelessWidget {
  const ProAnimAbLoop({super.key, required this.label});

  final String label;

  static const _touch = <PaTap>[
    (0, 10, 46, 1, 0),
    (6, 10, 46, 1, 0),
    (11, 6.1, 34.2, 1, 1),
    (14, 6.1, 34.2, 1, 1),
    (15, 6.1, 34.2, .8, 1),
    (16.5, 6.1, 34.2, 1, 1),
    (24, 21.1, 34.2, 1, 1),
    (29, 21.1, 34.2, 1, 1),
    (30, 21.1, 34.2, .8, 1),
    (31.5, 21.1, 34.2, 1, 1),
    (38, 24, 46, 1, 0),
    (100, 24, 46, 1, 0),
  ];

  /// Play head (`pa6-head`, linear): plays to A, on to B, then back to A four times.
  static double _head(double p) => kv(p, const [
    (0, 0),
    (15, .3),
    (30, .6),
    (30.01, .3),
    (45, .6),
    (45.01, .3),
    (60, .6),
    (60.01, .3),
    (75, .6),
    (75.01, .3),
    (90, .6),
    (94, .6),
    (96, .6),
    (97, 0),
    (100, 0),
  ], curve: Curves.linear);
  static double _headO(double p) => kv(p, const [(0, 1), (94, 1), (96, 0), (97, 0), (100, 1)], curve: Curves.linear);
  static double _segO(double p) => kv(p, const [(0, 0), (30, 0), (31, 1), (93, 1), (96, 0), (100, 0)]);

  /// Markers A and B: (opacity, y offset).
  static (double, double) _mark(double p, double shown) =>
      (kv(p, [(0, 0), (shown - 1.5, 0), (shown, 1), (93, 1), (96, 0), (100, 0)]), kv(p, [(0, -1), (shown - 1.5, -1), (shown, 0), (100, 0)]));

  @override
  Widget build(BuildContext context) {
    return PaStage(
      label: label,
      stillAt: 50,
      seconds: 7,
      player: (p, cq) {
        final counts = [
          kv(p, const [(0, 0), (30, 0), (30.01, 1), (45, 1), (45.01, 0), (100, 0)]),
          kv(p, const [(0, 0), (45, 0), (45.01, 1), (60, 1), (60.01, 0), (100, 0)]),
          kv(p, const [(0, 0), (60, 0), (60.01, 1), (75, 1), (75.01, 0), (100, 0)]),
          kv(p, const [(0, 0), (75, 0), (75.01, 1), (93, 1), (96, 0), (100, 0)]),
        ];
        return [
          ...paNight(cq),
          paTag(
            cq,
            [for (var i = 0; i < 4; i++) ('↻ ${i + 1}', counts[i])],
            minWidth: 8,
            opacity: kv(p, const [(0, 0), (30, 0), (30.01, 1), (93, 1), (96, 0), (100, 0)]),
          ),
          Positioned(
            left: 1.4 * cq,
            right: 1.4 * cq,
            bottom: 1.2 * cq,
            height: 0.45 * cq,
            child: _Bar(p: p, cq: cq, base: const Color(0x4DFFFFFF), head: Colors.white, markTop: -3.4, segOnTop: false),
          ),
        ];
      },
      phone: (p, cq) {
        (Color, Color, double) button(double tap) {
          final on = kv(p, [(0, 0), (tap - 1, 0), (tap + 1, 1), (93, 1), (96, 0), (100, 0)]);
          final s = kv(p, [(0, 1), (tap - 1, 1), (tap, .88), (tap + 1, 1), (100, 1)]);
          return (Color.lerp(PaColors.button, PaColors.blue, on)!, Color.lerp(PaColors.chipInk, Colors.white, on)!, s);
        }

        Widget abButton(String text, (Color, Color, double) look) => Transform.scale(
          scale: look.$3,
          child: Container(
            width: 9 * cq,
            height: 6.4 * cq,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: look.$1, borderRadius: BorderRadius.circular(1.4 * cq)),
            child: Text(
              text,
              style: obText(cq, 2.6, color: look.$2, weight: FontWeight.w700, height: 1),
            ),
          ),
        );

        return [
          Positioned(
            left: 1.6 * cq,
            right: 1.6 * cq,
            top: 24 * cq,
            height: 0.7 * cq,
            child: _Bar(p: p, cq: cq, base: PaColors.track, head: PaColors.ink, markTop: -3.2, segOnTop: true),
          ),
          Positioned(
            left: 1.6 * cq,
            right: 1.6 * cq,
            top: 31 * cq,
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [abButton('[', button(15)), abButton(']', button(30))]),
          ),
          paTouch(p, cq, _touch),
        ];
      },
    );
  }
}

/// A progress bar with the A-B part, the play head and the A and B markers
/// (`.pa-prog` on the laptop, `.pa-abtrack` on the phone).
class _Bar extends StatelessWidget {
  const _Bar({required this.p, required this.cq, required this.base, required this.head, required this.markTop, required this.segOnTop});

  final double p;
  final double cq;
  final Color base;
  final Color head;
  final double markTop;

  /// The phone draws the A-B part over the play head (`z-index: 1`).
  final bool segOnTop;

  @override
  Widget build(BuildContext context) {
    final segO = ProAnimAbLoop._segO(p);
    final seg = Positioned(
      left: 0,
      right: 0,
      top: -0.2 * cq,
      bottom: -0.2 * cq,
      child: Stack(
        children: [paFill(start: .3, end: .6, color: const Color(0x8C60A5FA), opacity: segO)],
      ),
    );
    final playHead = paFill(end: ProAnimAbLoop._head(p), color: head, opacity: ProAnimAbLoop._headO(p));
    return LayoutBuilder(
      builder: (context, box) {
        Widget mark(String text, double at, double shown) {
          final (o, y) = ProAnimAbLoop._mark(p, shown);
          if (o <= 0) return const SizedBox.shrink();
          return Positioned(
            left: box.maxWidth * at - 1.3 * cq,
            top: (markTop + y) * cq,
            width: 2.6 * cq,
            height: 3.1 * cq,
            child: Opacity(
              opacity: o.clamp(0, 1),
              child: Column(
                children: [
                  Container(
                    width: 2.6 * cq,
                    height: 2.6 * cq,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(color: PaColors.blue, borderRadius: BorderRadius.circular(0.6 * cq)),
                    child: Text(
                      text,
                      style: obText(cq, 1.6, color: Colors.white, weight: FontWeight.w700, height: 1),
                    ),
                  ),
                  CustomPaint(size: Size(cq, 0.5 * cq), painter: const _Pointer()),
                ],
              ),
            ),
          );
        }

        return Stack(
          clipBehavior: Clip.none,
          children: [
            DecoratedBox(
              decoration: BoxDecoration(color: base, borderRadius: BorderRadius.circular(cq)),
              child: const SizedBox.expand(),
            ),
            if (segOnTop) ...[playHead, seg] else ...[seg, playHead],
            mark('A', .3, 16),
            mark('B', .6, 31),
          ],
        );
      },
    );
  }
}

/// The marker's small triangle pointing down at the bar.
class _Pointer extends CustomPainter {
  const _Pointer();

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width / 2, size.height)
      ..close();
    canvas.drawPath(path, Paint()..color = PaColors.blue);
  }

  @override
  bool shouldRepaint(_Pointer old) => false;
}
