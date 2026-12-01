import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:zappit/features/onboarding/presentation/widgets/ob_stage.dart';

/// QR screen (design OB-3, `.gpt` in `zappit-app.css` v43): one browser
/// toolbar row, 48pt high and as wide as the content; the cursor moves from
/// the address field to the Zappit icon and clicks it. 3.2-second loop.
/// Values are in pt (not cq: the row has a fixed height), from the stage's
/// top left inside its 1pt border. The design's x positions are for a 342pt
/// stage; the icon's comes from the layout so it stays on the icon at any
/// width.
class Ob3Animation extends StatefulWidget {
  const Ob3Animation({super.key, required this.label});

  /// Read by screen readers (the row is a picture).
  final String label;

  @override
  State<Ob3Animation> createState() => _Ob3AnimationState();
}

class _Ob3AnimationState extends State<Ob3Animation> with SingleTickerProviderStateMixin {
  late final _loop = AnimationController(vsync: this, duration: const Duration(milliseconds: 3200));

  /// With reduce motion on: the icon lit, cursor on it.
  static const _stillAt = 60.0;

  static const _height = 48.0;
  static const _pad = 14.0;
  static const _gap = 10.0;
  static const _zap = 32.0;
  static const _puzzle = 18.0;
  static const _cursor = 22.0;

  static const _puzzleSvg =
      '<svg viewBox="0 0 24 24" fill="#6E6E7C"><path d="M20.5 11H19V7a2 2 0 0 0-2-2h-4V3.5a2.5 2.5 0 0 0-5 0V5H4a2 2 0 0 0-2 2v3.8h1.5a2.7 2.7 0 0 1 0 5.4H2V20a2 2 0 0 0 2 2h3.8v-1.5a2.7 2.7 0 0 1 5.4 0V22H17a2 2 0 0 0 2-2v-4h1.5a2.5 2.5 0 0 0 0-5z"/></svg>';
  static const _cursorSvg =
      '<svg viewBox="0 0 24 24"><path d="M5 3l14 8.5-6.2 1.3L9.6 19z" fill="#F2F2F5" stroke="#0D0D11" stroke-width="1.2" stroke-linejoin="round"/></svg>';

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _loop.stop();
    } else if (!_loop.isAnimating) {
      _loop.repeat();
    }
  }

  @override
  void dispose() {
    _loop.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final still = MediaQuery.disableAnimationsOf(context);
    return Semantics(
      image: true,
      label: widget.label,
      excludeSemantics: true,
      child: RepaintBoundary(
        child: Container(
          height: _height,
          decoration: BoxDecoration(
            color: ObColors.stage,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: ObColors.hairline),
          ),
          child: LayoutBuilder(builder: (context, box) {
            final w = box.maxWidth; // inside the border
            // Same spot on the icon as the design: 279 on a 340pt row whose icon is at 266.
            final zapLeft = w - _pad - _puzzle - _gap - _zap;
            final iconX = zapLeft + 13;
            final startX = w * 150 / 340;
            return AnimatedBuilder(
              animation: _loop,
              builder: (context, _) {
                final p = still ? _stillAt : _loop.value * 100;
                final press = kf(p, [0, 45, 48, 70, 80, 100], [0, 0, 0.14, 0.14, 0, 0]);
                final ringOpacity = kf(p, [0, 46, 49, 66, 100], [0, 0, 1, 0, 0]);
                final ringScale = kf(p, [0, 46, 49, 66, 100], [0.7, 0.7, 1, 1.7, 1.7]);
                final cursorOpacity = kf(p, [0, 6, 14, 80, 90, 100], [0, 0, 1, 1, 0, 0]);
                final cursorX = kf(p, [0, 14, 42, 100], [startX, startX, iconX, iconX]);
                final cursorY = kf(p, [0, 14, 42, 100], [22, 22, 21, 21]);
                final cursorScale = kf(p, [0, 42, 47, 53, 100], [1, 1, 0.82, 1, 1]);
                return Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: _pad),
                      child: Row(
                        spacing: _gap,
                        children: [
                          Row(
                            spacing: 5,
                            children: [
                              for (var i = 0; i < 3; i++)
                                Container(width: 8, height: 8, decoration: const BoxDecoration(color: ObColors.dot, shape: BoxShape.circle)),
                            ],
                          ),
                          Expanded(
                            child: Container(
                              height: 22,
                              decoration: BoxDecoration(color: ObColors.field, borderRadius: BorderRadius.circular(999)),
                            ),
                          ),
                          SizedBox.square(
                            dimension: _zap,
                            child: Stack(
                              clipBehavior: Clip.none,
                              alignment: Alignment.center,
                              children: [
                                Positioned.fill(
                                  child: DecoratedBox(
                                    decoration: BoxDecoration(
                                      color: Colors.white.withValues(alpha: press),
                                      borderRadius: BorderRadius.circular(9),
                                    ),
                                  ),
                                ),
                                const ObLogo(size: 24, radius: 6),
                                Positioned.fill(
                                  child: Opacity(
                                    opacity: ringOpacity.clamp(0, 1),
                                    child: Transform.scale(
                                      scale: ringScale,
                                      child: DecoratedBox(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(10),
                                          border: Border.all(color: ObColors.blueLight, width: 2),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SvgPicture.string(_puzzleSvg, width: _puzzle, height: _puzzle),
                        ],
                      ),
                    ),
                    Positioned(
                      left: 0,
                      top: 0,
                      width: _cursor,
                      height: _cursor,
                      child: Opacity(
                        opacity: cursorOpacity.clamp(0, 1),
                        child: Transform.translate(
                          offset: Offset(cursorX, cursorY),
                          child: Transform.scale(scale: cursorScale, child: SvgPicture.string(_cursorSvg)),
                        ),
                      ),
                    ),
                  ],
                );
              },
            );
          }),
        ),
      ),
    );
  }
}
