import 'dart:ui' show DisplayFeature, DisplayFeatureState, DisplayFeatureType;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zappit/core/extensions/context_extensions.dart';
import 'package:zappit/core/layout/fold_layout.dart';
import 'package:zappit/features/remote/presentation/widgets/dpad_panel.dart';

/// Builds a box of [size] and hands its context to [read].
Future<void> _with(WidgetTester tester, Size size, void Function(BuildContext) read, {List<DisplayFeature> features = const []}) async {
  await tester.pumpWidget(
    MediaQuery(
      data: MediaQueryData(size: size, displayFeatures: features),
      child: Builder(builder: (context) {
        read(context);
        return const SizedBox.shrink();
      }),
    ),
  );
}

void main() {
  testWidgets('layout class by window size', (tester) async {
    final cases = {
      const Size(390, 844): (fold: false, tablet: false), // phone
      const Size(1040, 744): (fold: true, tablet: false), // foldable inner screen
      const Size(1194, 834): (fold: true, tablet: false), // iPad landscape
      const Size(834, 1194): (fold: false, tablet: true), // iPad portrait
      const Size(507, 834): (fold: false, tablet: false), // iPad Split View, narrow
      const Size(744, 1133): (fold: false, tablet: true), // iPad mini portrait
    };
    for (final MapEntry(key: size, value: expected) in cases.entries) {
      await _with(tester, size, (context) {
        expect(context.isFold, expected.fold, reason: '$size fold');
        expect(context.isTablet, expected.tablet, reason: '$size tablet');
      });
    }
  });

  testWidgets('panes keep clear of the middle and the rail', (tester) async {
    await _with(tester, const Size(1040, 744), (context) {
      final p = FoldLayout.panes(context, origin: FoldLayout.railWidth);
      expect(p.leftStart, 96);
      expect(p.leftEnd, 496);
      expect(p.rightStart, 544);
      expect(p.rightEnd, 1016);
    });
  });

  testWidgets('panes keep clear of a reported hinge', (tester) async {
    const hinge = DisplayFeature(bounds: Rect.fromLTRB(560, 0, 580, 744), type: DisplayFeatureType.hinge, state: DisplayFeatureState.postureFlat);
    await _with(tester, const Size(1140, 744), features: const [hinge], (context) {
      final p = FoldLayout.panes(context);
      expect(p.leftEnd, lessThanOrEqualTo(560));
      expect(p.rightStart, greaterThanOrEqualTo(580));
    });
  });

  testWidgets('tablet d-pad grows with the screen, full size from an iPad mini', (tester) async {
    final cases = {
      const Size(390, 844): (scale: 1.0, width: double.infinity), // phone
      const Size(669, 951): (scale: 1.0 + 0.5 * 69 / 144, width: 312 * (1.0 + 0.5 * 69 / 144)), // foldable held upright
      const Size(744, 1133): (scale: 1.5, width: 468.0), // iPad mini
      const Size(834, 1194): (scale: 1.5, width: 468.0), // iPad
    };
    for (final MapEntry(key: size, value: expected) in cases.entries) {
      await _with(tester, size, (context) {
        expect(DpadPanel.scaleOf(context), closeTo(expected.scale, 1e-9), reason: '$size scale');
        expect(DpadPanel.maxWidthOf(context), expected.width.isInfinite ? double.infinity : closeTo(expected.width, 1e-9), reason: '$size width');
      });
    }
  });
}
