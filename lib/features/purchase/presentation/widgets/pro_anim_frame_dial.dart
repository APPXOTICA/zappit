import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:zappit/features/purchase/presentation/widgets/pro_anim_common.dart';

/// `pa3` · frame-by-frame dial: the video is paused; each notch of the dial
/// moves the ball one frame (0:12.00 → 0:12.13).
class ProAnimFrameDial extends StatelessWidget {
  const ProAnimFrameDial({super.key, required this.label});

  final String label;

  static const _times = ['0:12.00', '0:12.03', '0:12.07', '0:12.10', '0:12.13'];

  static const _touch = <PaTap>[
    (0, 22, 40, 1, 0),
    (8, 22, 40, 1, 0),
    (14, 19, 26.5, 1, 1),
    (18, 19, 26.5, 1, 1),
    (24, 17, 26.5, 1, 1),
    (30, 17, 26.5, 1, 1),
    (36, 15, 26.5, 1, 1),
    (42, 15, 26.5, 1, 1),
    (48, 13, 26.5, 1, 1),
    (54, 13, 26.5, 1, 1),
    (60, 11, 26.5, 1, 1),
    (64, 11, 26.5, 1, 1),
    (70, 11, 34, 1, 0),
    (100, 11, 34, 1, 0),
  ];

  /// Opacity of each time on the badge (`pa3-f1..f5`).
  static List<double> _frames(double p) => [
    kv(p, const [(0, 1), (23.9, 1), (24, 0), (96, 0), (97, 1), (100, 1)]),
    kv(p, const [(0, 0), (23.9, 0), (24, 1), (35.9, 1), (36, 0), (100, 0)]),
    kv(p, const [(0, 0), (35.9, 0), (36, 1), (47.9, 1), (48, 0), (100, 0)]),
    kv(p, const [(0, 0), (47.9, 0), (48, 1), (59.9, 1), (60, 0), (100, 0)]),
    kv(p, const [(0, 0), (59.9, 0), (60, 1), (96, 1), (97, 0), (100, 0)]),
  ];

  @override
  Widget build(BuildContext context) {
    return PaStage(
      label: label,
      stillAt: 40,
      player: (p, cq) {
        // `step-end`: the ball jumps a frame at each notch.
        const at = <double>[0, 24, 36, 48, 60, 90, 96, 97, 100];
        final bx = kv(p, [
          for (final (i, v) in const <double>[0, 6, 12, 18, 24, 24, 0, 0, 0].indexed) (at[i], v),
        ], curve: paStepEnd);
        final by = kv(p, [
          for (final (i, v) in const <double>[0, -2.6, -4.2, -4.4, -3, -3, 0, 0, 0].indexed) (at[i], v),
        ], curve: paStepEnd);
        final bo = kv(p, const [(0, 1), (90, 0), (96, 0), (97, 1), (100, 1)], curve: paStepEnd);
        final o = _frames(p);
        return [
          // `.pa-court`: sky, then grass from 64%.
          const Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0xFF1E3A5F), Color(0xFF13263F), Color(0xFF0F5132), Color(0xFF0F5132)],
                  stops: [0, 0.64, 0.64, 1],
                ),
              ),
            ),
          ),
          Positioned(
            left: (paPlayerW / 2 - 0.25) * cq,
            bottom: 0,
            width: 0.5 * cq,
            height: 13 * cq,
            child: const ColoredBox(color: Color(0xCCE9E9F0)),
          ),
          Positioned(
            left: 8 * cq,
            top: 14 * cq,
            width: 2.8 * cq,
            height: 2.8 * cq,
            child: CustomPaint(painter: _GhostPainter(cq)),
          ),
          if (bo > 0)
            Positioned(
              left: (8 + bx) * cq,
              top: (14 + by) * cq,
              width: 2.8 * cq,
              height: 2.8 * cq,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: const Color(0xFFD9F99D),
                  shape: BoxShape.circle,
                  boxShadow: [BoxShadow(color: const Color(0x99D9F99D), blurRadius: 1.2 * cq)],
                ),
              ),
            ),
          // `.pa-pause`
          Positioned(
            left: 1.4 * cq,
            top: 1.4 * cq,
            width: 3.4 * cq,
            height: 3.4 * cq,
            child: Container(
              decoration: const BoxDecoration(color: PaColors.tag, shape: BoxShape.circle),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                spacing: 0.45 * cq,
                children: [
                  for (var i = 0; i < 2; i++)
                    Container(
                      width: 0.55 * cq,
                      height: 1.5 * cq,
                      decoration: BoxDecoration(color: PaColors.ink, borderRadius: BorderRadius.circular(0.2 * cq)),
                    ),
                ],
              ),
            ),
          ),
          paTag(cq, [for (var i = 0; i < 5; i++) (_times[i], o[i])], minWidth: 9),
        ];
      },
      phone: (p, cq) {
        final shift = kv(p, const [(0, 0), (18, 0), (24, -2), (30, -2), (36, -4), (42, -4), (48, -6), (54, -6), (60, -8), (100, -8)], curve: Curves.linear);
        return [
          paLabel(cq, 'Frame', top: 17),
          Positioned(
            left: 1.6 * cq,
            right: 1.6 * cq,
            top: 22 * cq,
            height: 9 * cq,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(1.6 * cq),
              child: ColoredBox(
                color: PaColors.panel,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    // `.pa-ticks`: notches every 2 cq, faded at both ends; the
                    // fade moves with them (the mask is on the same element).
                    Positioned(
                      left: -4 * cq,
                      right: -12 * cq,
                      top: 2 * cq,
                      bottom: 2 * cq,
                      child: Transform.translate(
                        offset: Offset(shift * cq, 0),
                        child: ShaderMask(
                          blendMode: BlendMode.dstIn,
                          shaderCallback: (rect) => const LinearGradient(
                            colors: [Colors.transparent, Colors.black, Colors.black, Colors.transparent],
                            stops: [0, .25, .75, 1],
                          ).createShader(rect),
                          child: CustomPaint(painter: _TicksPainter(cq), child: const SizedBox.expand()),
                        ),
                      ),
                    ),
                    Positioned(
                      left: ((paPhoneW - 3.2) / 2 - 0.22) * cq,
                      top: 1.2 * cq,
                      bottom: 1.2 * cq,
                      width: 0.45 * cq,
                      child: DecoratedBox(
                        decoration: BoxDecoration(color: PaColors.blueLight, borderRadius: BorderRadius.circular(cq)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            left: (paPhoneW / 2 - 5) * cq,
            top: 37 * cq,
            width: 10 * cq,
            height: 10 * cq,
            child: Container(
              alignment: Alignment.center,
              decoration: const BoxDecoration(color: PaColors.blue, shape: BoxShape.circle),
              child: paSvg(paPlaySvg, 4.6 * cq, Colors.white),
            ),
          ),
          paTouch(p, cq, _touch, curve: Curves.linear),
        ];
      },
    );
  }
}

class _TicksPainter extends CustomPainter {
  const _TicksPainter(this.cq);

  final double cq;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = const Color(0xFF6E6E7C);
    for (var x = 0.0; x < size.width; x += 2 * cq) {
      canvas.drawRect(Rect.fromLTWH(x, 0, 0.3 * cq, size.height), paint);
    }
  }

  @override
  bool shouldRepaint(_TicksPainter old) => old.cq != cq;
}

/// `.pa-ghost`: dashed ring where the ball started.
class _GhostPainter extends CustomPainter {
  const _GhostPainter(this.cq);

  final double cq;

  @override
  void paint(Canvas canvas, Size size) {
    final stroke = 0.3 * cq;
    final paint = Paint()
      ..color = const Color(0x73D9F99D)
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke;
    final rect = (Offset.zero & size).deflate(stroke / 2);
    const dashes = 10;
    const sweep = 2 * math.pi / dashes;
    for (var i = 0; i < dashes; i++) {
      canvas.drawArc(rect, i * sweep, sweep * 0.55, false, paint);
    }
  }

  @override
  bool shouldRepaint(_GhostPainter old) => old.cq != cq;
}
