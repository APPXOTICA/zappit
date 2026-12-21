import 'dart:math' as math;
import 'dart:ui' show DisplayFeatureType;

import 'package:flutter/material.dart';

/// Two-pane layout ("fold", design `zappit-fold.css`): a foldable's inner
/// screen and tablets in landscape. The screen splits at the hinge: the left
/// pane is for reading and lists, the right pane for the controls. Nothing
/// sits on the hinge.
///
/// Decided by the window's size, not the device: a narrow Split View window
/// or a folded phone gets the phone layout, a tablet in portrait the tablet
/// column. Android foldables report their hinge
/// (`MediaQuery.displayFeatures`) and the panes keep clear of it; iOS reports
/// none, so the split is the middle of the screen (where the iPhone's fold is).
abstract final class FoldLayout {
  /// Narrowest window that gets two panes (Material "expanded"); it must also
  /// be wider than tall.
  static const double minWidth = 840;

  /// The navigation rail that replaces the bottom bar.
  static const double railWidth = 80;

  /// Space between the panes (centred on the hinge).
  static const double paneGap = 48;

  /// Space between the screen edge and a pane.
  static const double sidePadding = 24;

  /// Space between the rail and the left pane.
  static const double railGap = 16;

  static bool of(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return size.width >= minWidth && size.width > size.height;
  }

  /// The hinge in screen coordinates (left and right edges; the same for a
  /// screen that folds without a gap, or none reported).
  static ({double start, double end}) hinge(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    for (final feature in MediaQuery.displayFeaturesOf(context)) {
      if (feature.type == DisplayFeatureType.cutout) continue;
      final b = feature.bounds;
      // A vertical fold or hinge across the screen.
      if (b.height >= size.height * 0.5 && b.width < size.width / 3 && b.center.dx > size.width / 4 && b.center.dx < size.width * 3 / 4) {
        return (start: b.left, end: b.right);
      }
    }
    final mid = size.width / 2;
    return (start: mid, end: mid);
  }

  /// The two panes in screen coordinates (x from, x to). [origin] is where the
  /// page starts on the screen (the rail's width inside the tab shell).
  static ({double leftStart, double leftEnd, double rightStart, double rightEnd}) panes(
    BuildContext context, {
    double origin = 0,
    double gap = paneGap,
    double side = sidePadding,
  }) {
    final size = MediaQuery.sizeOf(context);
    final padding = MediaQuery.paddingOf(context);
    final h = hinge(context);
    final mid = (h.start + h.end) / 2;
    final half = math.max(gap / 2, (h.end - h.start) / 2 + 12);
    final leftStart = origin > 0 ? origin + railGap : math.max(side, padding.left);
    return (
      leftStart: leftStart,
      leftEnd: mid - half,
      rightStart: mid + half,
      rightEnd: size.width - math.max(side, padding.right),
    );
  }
}

/// Where the page sits on the screen: the tab shell's pages start after the
/// rail. [FoldSplit] and the right-pane sheets use it to find the hinge.
class FoldOrigin extends InheritedWidget {
  const FoldOrigin({super.key, required this.x, required super.child});

  final double x;

  static double of(BuildContext context) => context.dependOnInheritedWidgetOfExactType<FoldOrigin>()?.x ?? 0;

  @override
  bool updateShouldNotify(FoldOrigin oldWidget) => oldWidget.x != x;
}

/// Lays [left] and [right] out as the fold panes, each its own column,
/// filling the height it gets. [padding] is the top and bottom space.
class FoldSplit extends StatelessWidget {
  const FoldSplit({
    super.key,
    required this.left,
    required this.right,
    this.top = 0,
    this.bottom = 0,
    this.gap = FoldLayout.paneGap,
    this.side = FoldLayout.sidePadding,
  });

  final Widget left;
  final Widget right;
  final double top;
  final double bottom;
  final double gap;
  final double side;

  @override
  Widget build(BuildContext context) {
    final origin = FoldOrigin.of(context);
    final p = FoldLayout.panes(context, origin: origin, gap: gap, side: side);
    return Padding(
      padding: EdgeInsets.only(top: top, bottom: bottom),
      child: Stack(
        children: [
          Positioned(top: 0, bottom: 0, left: p.leftStart - origin, width: math.max(0, p.leftEnd - p.leftStart), child: left),
          Positioned(top: 0, bottom: 0, left: p.rightStart - origin, width: math.max(0, p.rightEnd - p.rightStart), child: right),
        ],
      ),
    );
  }
}
