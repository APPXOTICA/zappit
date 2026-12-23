import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:zappit/features/onboarding/presentation/widgets/ob_stage.dart';

/// Pro benefit animations (design: `docs/design/zappit-pro-anim.css`, `.pa*`).
/// Same look as the onboarding scenes: a laptop playing a video and the phone
/// remote; a touch dot taps the phone and the laptop answers. Each scene is a
/// 16:11 box, sizes in `cq` (1% of the box width, CSS `cqw`), one 6-second
/// loop (A-B loop 7). Times are the CSS keyframe percentages, read with
/// [kf]; the drawn words ("Ad", "Skip Ad", "Speed"…) are part of the picture
/// and not translated.

/// Colours of the drawing (fixed: part of the picture).
abstract final class PaColors {
  static const box = Color(0xFF121216);
  static const glow = Color(0x293B82F6); // rgba(59,130,246,.16)
  static const frame = Color(0xFF2C2C38);
  static const screen = Color(0xFFF4F4F7);
  static const chrome = Color(0xFFDEDEE5);
  static const chromeDot = Color(0xFFB5B5C0);
  static const phone = Color(0xFF050508);
  static const label = Color(0xFF8A8A96);
  static const panel = Color(0xFF16161C);
  static const button = Color(0xFF1C1C24);
  static const buttonInk = Color(0xFFA1A1AE);
  static const chipInk = Color(0xFFD4D4DC);
  static const track = Color(0xFF2C2C38);
  static const ink = Color(0xFFF2F2F5);
  static const blue = Color(0xFF3B82F6);
  static const blueLight = Color(0xFF60A5FA);
  static const blueSoft = Color(0xFF1C2B4A);
  static const tag = Color(0xBF0D0D11); // rgba(13,13,17,.75)
  static const yellow = Color(0xFFFACC15);
  static const dark = Color(0xFF1C1C24);
}

/// Player size inside the laptop (`.pa-player`), in cq.
const paPlayerW = 53.2;
const paPlayerH = 28.6;

/// Phone screen size inside its frame (`.pa-ph`), in cq.
const paPhoneW = 27.2;
const paPhoneH = 56.2;

/// Value at [p] of keyframes `(time, value)` (see [kf]).
double kv(double p, List<(double, double)> frames, {Curve curve = Curves.easeInOut}) =>
    kf(p, [for (final f in frames) f.$1], [for (final f in frames) f.$2], curve: curve);

/// Colour at [p] of keyframes `(time, colour)`.
Color kc(double p, List<(double, Color)> frames, {Curve curve = Curves.easeInOut}) {
  if (p <= frames.first.$1) return frames.first.$2;
  for (var i = 1; i < frames.length; i++) {
    if (p <= frames[i].$1) {
      final span = frames[i].$1 - frames[i - 1].$1;
      final x = span <= 0 ? 1.0 : curve.transform((p - frames[i - 1].$1) / span);
      return Color.lerp(frames[i - 1].$2, frames[i].$2, x)!;
    }
  }
  return frames.last.$2;
}

/// CSS `step-end`: holds the start value until the end of each interval.
const paStepEnd = Threshold(1.0);

/// A keyframe of the touch dot and the ripple: position (phone screen, cq),
/// scale and opacity. Keyframes the CSS gives without a scale have 1.
typedef PaTap = (double t, double x, double y, double s, double o);

/// The 16:11 box: a laptop on the left, the phone on the right. [player]
/// builds the video (children of a stack the player's size, [paPlayerW] ×
/// [paPlayerH] cq); [phone] the phone screen ([paPhoneW] × [paPhoneH]).
class PaStage extends StatelessWidget {
  const PaStage({super.key, required this.label, required this.stillAt, required this.player, required this.phone, this.seconds = 6});

  final String label;
  final double stillAt;
  final int seconds;
  final List<Widget> Function(double p, double cq) player;
  final List<Widget> Function(double p, double cq) phone;

  @override
  Widget build(BuildContext context) {
    return ObStage(
      label: label,
      stillAt: stillAt,
      seconds: seconds,
      aspectRatio: 16 / 11,
      color: PaColors.box,
      builder: (context, p, cq) => Stack(
        clipBehavior: Clip.none,
        children: [
          // `.pa::before`: a soft blue light behind the devices.
          Positioned(
            left: 18 * cq,
            top: 4 * cq,
            width: 64 * cq,
            height: 64 * cq,
            child: Transform.scale(
              scaleX: 84 / 64,
              child: const DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(colors: [PaColors.glow, Color(0x003B82F6)]),
                ),
              ),
            ),
          ),
          _Laptop(cq: cq, children: player(p, cq)),
          // `.pa-base`
          Positioned(
            left: 0,
            top: 49.6 * cq,
            width: 65 * cq,
            height: 2.8 * cq,
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.vertical(top: Radius.circular(0.4 * cq), bottom: Radius.circular(2 * cq)),
                gradient: const LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Color(0xFF3A3A48), Color(0xFF23232D)]),
              ),
            ),
          ),
          _Phone(cq: cq, children: phone(p, cq)),
        ],
      ),
    );
  }
}

class _Laptop extends StatelessWidget {
  const _Laptop({required this.cq, required this.children});

  final double cq;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 3 * cq,
      top: 12 * cq,
      width: 59 * cq,
      height: 38 * cq,
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: PaColors.screen,
          border: Border.all(color: PaColors.frame, width: 0.9 * cq),
          borderRadius: BorderRadius.vertical(top: Radius.circular(2.2 * cq), bottom: Radius.circular(0.8 * cq)),
        ),
        child: Stack(
          children: [
            // `.pa-chrome`: window dots and the address field.
            Positioned(
              left: 0,
              right: 0,
              top: 0,
              height: 4 * cq,
              child: Container(
                color: PaColors.chrome,
                padding: EdgeInsets.symmetric(horizontal: 1.4 * cq),
                child: Row(
                  spacing: cq,
                  children: [
                    Row(
                      spacing: 0.6 * cq,
                      children: [
                        for (var i = 0; i < 3; i++)
                          Container(
                            width: cq,
                            height: cq,
                            decoration: const BoxDecoration(color: PaColors.chromeDot, shape: BoxShape.circle),
                          ),
                      ],
                    ),
                    Expanded(
                      child: Container(
                        height: 2.2 * cq,
                        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(cq * 2)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              left: 2 * cq,
              top: 5.6 * cq,
              width: paPlayerW * cq,
              height: paPlayerH * cq,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(0.9 * cq),
                child: DecoratedBox(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0xFF1A2558), Color(0xFF0E1430)],
                      stops: [0, 0.7],
                    ),
                  ),
                  child: Stack(clipBehavior: Clip.none, children: children),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Phone extends StatelessWidget {
  const _Phone({required this.cq, required this.children});

  final double cq;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 67 * cq,
      top: 5 * cq,
      width: 29 * cq,
      height: 58 * cq,
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: PaColors.phone,
          border: Border.all(color: PaColors.frame, width: 0.9 * cq),
          borderRadius: BorderRadius.circular(5 * cq),
          boxShadow: [BoxShadow(color: const Color(0x99000000), offset: Offset(0, 2 * cq), blurRadius: 6 * cq)],
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // `.pa-island`
            Positioned(
              left: (paPhoneW - 8) / 2 * cq,
              top: 1.5 * cq,
              width: 8 * cq,
              height: 2.2 * cq,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(2 * cq),
                  border: Border.all(color: const Color(0xFF1C1C24)),
                ),
              ),
            ),
            ...children,
          ],
        ),
      ),
    );
  }
}

/// The night road video (stars, moon, road, car): `.pa-star`, `.pa-moon`,
/// `.pa-road`, `.pa-car`. [roadShift] moves the lane marks (cq, `pa2-road`).
List<Widget> paNight(double cq, {double roadShift = 0}) => [
  for (final (x, y) in const [(12.0, 14.0), (30.0, 28.0), (52.0, 10.0), (64.0, 34.0)])
    Positioned(
      left: x / 100 * paPlayerW * cq,
      top: y / 100 * paPlayerH * cq,
      width: 0.45 * cq,
      height: 0.45 * cq,
      child: const DecoratedBox(
        decoration: BoxDecoration(color: Color(0xB3C7D2FE), shape: BoxShape.circle),
      ),
    ),
  Positioned(
    right: 15 * cq,
    top: 3 * cq,
    width: 4.4 * cq,
    height: 4.4 * cq,
    child: DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0xFFF5F0DC),
        shape: BoxShape.circle,
        boxShadow: [BoxShadow(color: const Color(0x59F5F0DC), blurRadius: 2.4 * cq)],
      ),
    ),
  ),
  Positioned(
    left: 0,
    right: 0,
    bottom: 0,
    height: 6 * cq,
    child: CustomPaint(
      painter: _RoadPainter(cq: cq, shift: roadShift),
    ),
  ),
  Positioned(
    left: 12 * cq,
    bottom: 3.4 * cq,
    width: 7 * cq,
    height: 3 * cq,
    child: _Car(cq: cq),
  ),
];

class _RoadPainter extends CustomPainter {
  const _RoadPainter({required this.cq, required this.shift});

  final double cq;
  final double shift;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = const Color(0xFF16192B));
    final dash = Paint()..color = const Color(0xFFE9E9F0);
    final period = 6 * cq;
    final top = (size.height - 0.4 * cq) * 0.45;
    var x = (shift * cq) % period;
    if (x > 0) x -= period;
    for (; x < size.width; x += period) {
      canvas.drawRect(Rect.fromLTWH(x, top, 2 * cq, 0.4 * cq), dash);
    }
  }

  @override
  bool shouldRepaint(_RoadPainter old) => old.shift != shift || old.cq != cq;
}

class _Car extends StatelessWidget {
  const _Car({required this.cq});

  final double cq;

  @override
  Widget build(BuildContext context) {
    Widget wheel(double left) => Positioned(
      left: left * cq,
      bottom: 0,
      width: 1.5 * cq,
      height: 1.5 * cq,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: const Color(0xFF0D0D11),
          shape: BoxShape.circle,
          border: Border.all(color: const Color(0xFF6E6E7C), width: 0.3 * cq),
        ),
      ),
    );
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned(
          left: 1.5 * cq,
          width: 3.5 * cq,
          bottom: 1.8 * cq,
          height: 1.2 * cq,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: const Color(0xFF2563EB),
              borderRadius: BorderRadius.only(topLeft: Radius.circular(0.8 * cq), topRight: Radius.circular(0.9 * cq)),
            ),
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 0.6 * cq,
          height: 1.4 * cq,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: PaColors.blue,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(0.6 * cq),
                topRight: Radius.circular(0.8 * cq),
                bottomLeft: Radius.circular(0.3 * cq),
                bottomRight: Radius.circular(0.3 * cq),
              ),
            ),
          ),
        ),
        wheel(0.98),
        wheel(4.34),
      ],
    );
  }
}

/// The player's progress bar (`.pa-prog`); [children] are its layers.
Widget paProg(double cq, List<Widget> children) => Positioned(
  left: 1.4 * cq,
  right: 1.4 * cq,
  bottom: 1.2 * cq,
  height: 0.45 * cq,
  child: Stack(
    clipBehavior: Clip.none,
    children: [
      DecoratedBox(
        decoration: BoxDecoration(color: const Color(0x4DFFFFFF), borderRadius: BorderRadius.circular(cq)),
        child: const SizedBox.expand(),
      ),
      ...children,
    ],
  ),
);

/// A filled part of a bar, from [start] to [end] (fractions of its width).
Widget paFill({required double end, double start = 0, required Color color, double opacity = 1, double radius = 100}) {
  if (opacity <= 0 || end <= start) return const SizedBox.shrink();
  return Positioned.fill(
    child: Opacity(
      opacity: opacity.clamp(0, 1),
      child: FractionallySizedBox(
        alignment: Alignment.centerLeft,
        widthFactor: end.clamp(0, 1),
        child: FractionallySizedBox(
          alignment: Alignment.centerRight,
          widthFactor: end <= 0 ? 0 : ((end - start) / end).clamp(0, 1),
          child: DecoratedBox(
            decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(radius)),
          ),
        ),
      ),
    ),
  );
}

/// The corner badge on the video (`.pa-tag`): [texts] are the stacked
/// words with their opacities; [minWidth] in cq.
Widget paTag(double cq, List<(String, double)> texts, {double minWidth = 5, double opacity = 1}) => Positioned(
  right: 1.4 * cq,
  top: 1.4 * cq,
  width: minWidth * cq,
  height: 3 * cq,
  child: Opacity(
    opacity: opacity.clamp(0, 1),
    child: DecoratedBox(
      decoration: BoxDecoration(color: PaColors.tag, borderRadius: BorderRadius.circular(3 * cq)),
      child: Stack(
        alignment: Alignment.center,
        children: [
          for (final (text, o) in texts)
            if (o > 0)
              Opacity(
                opacity: o.clamp(0, 1),
                child: Text(
                  text,
                  maxLines: 1,
                  softWrap: false,
                  overflow: TextOverflow.visible,
                  style: obText(cq, 1.8, color: PaColors.ink, weight: FontWeight.w600, height: 1),
                ),
              ),
        ],
      ),
    ),
  ),
);

/// Small caps label on the phone (`.pa-lbl`).
Widget paLabel(double cq, String text, {required double top}) => Positioned(
  left: 1.6 * cq,
  top: top * cq,
  child: Text(
    text.toUpperCase(),
    style: obText(cq, 1.6, color: PaColors.label, weight: FontWeight.w600, height: 1.25).copyWith(letterSpacing: 0.096 * cq),
  ),
);

/// The touch dot (`.pa-touch`) at [p] of [frames].
Widget paTouch(double p, double cq, List<PaTap> frames, {Curve curve = Curves.easeInOut}) => _tapMark(p, cq, frames, curve: curve, size: 6, ripple: false);

/// The ripple ring (`.pa-ripple`) at [p] of [frames].
Widget paRipple(double p, double cq, List<PaTap> frames) => _tapMark(p, cq, frames, size: 9, ripple: true);

Widget _tapMark(double p, double cq, List<PaTap> frames, {Curve curve = Curves.easeInOut, required double size, required bool ripple}) {
  double at(double Function(PaTap f) pick) => kv(p, [for (final f in frames) (f.$1, pick(f))], curve: curve);
  final o = at((f) => f.$5);
  if (o <= 0.001) return const SizedBox.shrink();
  final x = at((f) => f.$2);
  final y = at((f) => f.$3);
  final s = at((f) => f.$4);
  return Positioned(
    left: (x - size / 2) * cq,
    top: (y - size / 2) * cq,
    width: size * cq,
    height: size * cq,
    child: IgnorePointer(
      child: Opacity(
        opacity: o.clamp(0, 1),
        child: Transform.scale(
          scale: s,
          child: DecoratedBox(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: ripple ? null : const Color(0x8CF2F2F5),
              border: ripple ? Border.all(color: PaColors.blueLight, width: 0.5 * cq) : Border.all(color: const Color(0xD9FFFFFF), width: 0.4 * cq),
            ),
          ),
        ),
      ),
    ),
  );
}

/// An icon drawn from SVG markup in [color].
Widget paSvg(String svg, double size, Color color) => SvgPicture.string(svg, width: size, height: size, colorFilter: ColorFilter.mode(color, BlendMode.srcIn));

/// Loop icon (`.pa-flash`, `.pa-loopbtn`).
const paLoopSvg =
    '<svg viewBox="0 0 24 24" fill="none" stroke="#000" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round"><path d="M17 2.5 20.5 6 17 9.5"/><path d="M3.5 11V9.5A3.5 3.5 0 0 1 7 6h13.5"/><path d="M7 21.5 3.5 18 7 14.5"/><path d="M20.5 13v1.5A3.5 3.5 0 0 1 17 18H3.5"/></svg>';

/// Play triangle.
const paPlaySvg = '<svg viewBox="0 0 24 24"><path d="M8 5.6v12.8a1 1 0 0 0 1.5.86l10.2-6.4a1 1 0 0 0 0-1.72L9.5 4.74A1 1 0 0 0 8 5.6z"/></svg>';
