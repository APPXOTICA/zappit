import 'package:flutter/material.dart';
import 'package:zappit/core/constants/dimensions.dart';
import 'package:zappit/core/layout/fold_layout.dart';
import 'package:zappit/core/theme/app_tokens.dart';

extension BuildContextX on BuildContext {
  /// The single tablet column (portrait, or a wide Split View window). The
  /// two-pane layout ([isFold]) is not a tablet: its panes use phone sizes.
  bool get isTablet => MediaQuery.sizeOf(this).shortestSide > tabletBreakPoint && !isFold;
  bool get isPhone => !isTablet;

  /// Two panes split at the hinge: foldable inner screen, tablet landscape.
  bool get isFold => FoldLayout.of(this);
}

extension ContextTheme on BuildContext {
  AppTokens get tokens => Theme.of(this).extension<AppTokens>() ?? AppTokens.dark;
}
