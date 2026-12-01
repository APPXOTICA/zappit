import 'package:flutter/material.dart';
import 'package:zappit/core/extensions/context_extensions.dart';

/// Small underlined text link (design: 13pt, `--ink-muted`, underline offset
/// 2px). Used under the onboarding animation, under the QR camera and above
/// the version in More. The tap area reaches [ZpTextLink.slop] beyond the
/// text on every side, so place it [ZpTextLink.slop] closer than the design's
/// spacing.
class ZpTextLink extends StatelessWidget {
  const ZpTextLink({super.key, required this.label, required this.onTap, this.semanticsLabel});

  final String label;
  final VoidCallback onTap;

  /// Read instead of [label] (say where the link goes).
  final String? semanticsLabel;

  static const double slop = 8;

  @override
  Widget build(BuildContext context) {
    final color = context.tokens.inkMuted;
    return Semantics(
      link: true,
      label: semanticsLabel ?? label,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: slop / 2, vertical: slop),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              height: 18 / 13,
              fontWeight: FontWeight.w400,
              color: color,
              decoration: TextDecoration.underline,
              decorationColor: color,
            ),
          ),
        ),
      ),
    );
  }
}
