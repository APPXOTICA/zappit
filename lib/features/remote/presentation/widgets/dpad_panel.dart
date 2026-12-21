import 'package:zappit/core/barrel_files/ui_core.dart';
import 'package:zappit/shared/widgets/ds/ds.dart';

/// The d-pad shared by YouTube home, Netflix home and "Choose next video":
/// the arrow buttons (left / right full height, with up / down split in the
/// middle when [onUp] and [onDown] are given) and the Play button below.
///
/// Width: phones fill the space the page gives (its side padding); tablets stop
/// at [maxWidthOf]. Sizes below are the one place to adjust all three.
class DpadPanel extends StatelessWidget {
  const DpadPanel({
    super.key,
    required this.leftLabel,
    required this.rightLabel,
    required this.onLeft,
    required this.onRight,
    required this.playLabel,
    required this.onPlay,
    this.upLabel,
    this.downLabel,
    this.onUp,
    this.onDown,
    this.playText,
  });

  final String leftLabel;
  final String rightLabel;
  final VoidCallback onLeft;
  final VoidCallback onRight;
  final String? upLabel;
  final String? downLabel;
  final VoidCallback? onUp;
  final VoidCallback? onDown;

  /// Accessibility label of the Play button.
  final String playLabel;
  final VoidCallback onPlay;

  /// Text on the Play button instead of the icon (Netflix profile picker).
  final String? playText;

  // Sizes (adjust here).
  static const double rowHeightWithUpDown = 152;
  static const double rowHeightLeftRight = 96;
  static const double playHeight = 60;
  static const double gap = AppTokens.space2;
  static const double playGap = AppTokens.space3;

  /// Tablets: the d-pad's width at scale 1 (468 at the full 1.5).
  static const double baseWidthTablet = 312;

  /// Tablet scale range: 1.0 at the tablet break point (600), the full 1.5
  /// from an iPad mini's width (744) up. A smaller tablet window (a foldable
  /// held upright, 669) gets a d-pad in proportion, not the iPad's size.
  static const double fullScaleWidth = 744;
  static const double maxScale = 1.5;

  /// Phones 1.0; tablets 1.0 → 1.5 with the screen's short side.
  static double scaleOf(BuildContext context) {
    if (!context.isTablet) return 1.0;
    final side = MediaQuery.sizeOf(context).shortestSide;
    final t = ((side - tabletBreakPoint) / (fullScaleWidth - tabletBreakPoint)).clamp(0.0, 1.0);
    return 1.0 + (maxScale - 1.0) * t;
  }

  /// Max width of everything in the d-pad block.
  static double maxWidthOf(BuildContext context) => context.isTablet ? baseWidthTablet * scaleOf(context) : double.infinity;

  /// Height of the arrows and Play button, with the gap between them.
  static double heightOf(BuildContext context, {required bool upDown}) =>
      ((upDown ? rowHeightWithUpDown : rowHeightLeftRight) + playGap + playHeight) * scaleOf(context);

  @override
  Widget build(BuildContext context) {
    final scale = scaleOf(context);
    final upDown = onUp != null && onDown != null;
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidthOf(context)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: (upDown ? rowHeightWithUpDown : rowHeightLeftRight) * scale,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: ZpDirButton(icon: Icons.chevron_left_rounded, semanticLabel: leftLabel, onPressed: onLeft)),
                  const SizedBox(width: gap),
                  if (upDown) ...[
                    Expanded(
                      child: Column(
                        children: [
                          Expanded(child: ZpDirButton(icon: Icons.keyboard_arrow_up_rounded, semanticLabel: upLabel, onPressed: onUp)),
                          const SizedBox(height: gap),
                          Expanded(child: ZpDirButton(icon: Icons.keyboard_arrow_down_rounded, semanticLabel: downLabel, onPressed: onDown)),
                        ],
                      ),
                    ),
                    const SizedBox(width: gap),
                  ],
                  Expanded(child: ZpDirButton(icon: Icons.chevron_right_rounded, semanticLabel: rightLabel, onPressed: onRight)),
                ],
              ),
            ),
            const SizedBox(height: playGap),
            SizedBox(
              height: playHeight * scale,
              child: playText != null
                  ? ZpDirButton(label: playText, filled: true, onPressed: onPlay)
                  : ZpDirButton(icon: Icons.play_arrow_rounded, semanticLabel: playLabel, filled: true, onPressed: onPlay),
            ),
          ],
        ),
      ),
    );
  }
}
