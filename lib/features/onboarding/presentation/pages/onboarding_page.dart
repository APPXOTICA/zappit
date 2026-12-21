import 'dart:math' as math;

import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';
import 'package:zappit/core/barrel_files/localization.dart';
import 'package:zappit/core/barrel_files/riverpod_core.dart';
import 'package:zappit/core/barrel_files/ui_core.dart';
import 'package:zappit/core/constants/config.dart';
import 'package:zappit/core/routes/app_routes.dart';
import 'package:zappit/core/storage/preferences.dart';
import 'package:zappit/features/onboarding/presentation/widgets/ob0_animation.dart';
import 'package:zappit/features/onboarding/presentation/widgets/ob1_animation.dart';
import 'package:zappit/features/onboarding/presentation/widgets/ob2_animation.dart';
import 'package:zappit/shared/widgets/ds/ds.dart';
import 'package:zappit/shared/widgets/web_view_page.dart';

/// First run, before the QR screen (design: OB-0, OB-1, OB-2): welcome,
/// 1. add the extension on the computer, 2. how to scan its QR code. Done →
/// the QR screen; it is not shown again on its own (also skipped once this
/// phone has been connected). The QR screen's "How to install the extension"
/// link opens it again at step 1 (no welcome, `AppRoutes.installGuide`).
class OnboardingPage extends ConsumerStatefulWidget {
  const OnboardingPage({super.key});

  @override
  ConsumerState<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends ConsumerState<OnboardingPage> {
  static const _welcome = 0;
  static const _step1 = 1;
  static const _step2 = 2;

  /// First page shown: the welcome on first run, step 1 from the QR screen.
  late final int _start = context.canPop() ? _step1 : _welcome;
  late int _page = _start;

  void _done() {
    ref.read(preferencesProvider).setOnboardingDone();
    // Opened from the QR screen: back to it (the modal one stays open).
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.pair);
    }
  }

  void _back() => setState(() => _page--);

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    final first = _page == _start;

    final mainButton = ZpButton(
      label: switch (_page) {
        _welcome => s.onboardingGetStarted,
        _step1 => s.onboardingNext,
        _ => s.onboardingOpenQrScanner,
      },
      style: ZpButtonStyle.accent,
      onPressed: _page == _step2 ? _done : () => setState(() => _page++),
    );
    final topBar = _page == _welcome
        // No progress on the welcome: the empty row keeps the title where it is on the steps.
        ? const SizedBox(height: 44)
        : _TopBar(
            step: _page - 1,
            steps: 2,
            // Step 1 has a back button only when opened from the QR screen.
            onBack: _page == _step2 ? _back : (context.canPop() ? () => context.pop() : null),
          );

    // Fold layout: the words in the left pane; the steps, the picture and the
    // button in the right pane.
    if (context.isFold) {
      Widget fade(Widget child) => AnimatedSwitcher(
        duration: const Duration(milliseconds: 220),
        child: KeyedSubtree(key: ValueKey(_page), child: child),
      );
      return PopScope(
        canPop: first,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) _back();
        },
        child: Scaffold(
          backgroundColor: ZpAppIcon.background,
          body: SafeArea(
            left: false,
            right: false,
            child: FoldSplit(
              top: AppTokens.space4,
              bottom: AppTokens.space6,
              gap: 64,
              side: 32,
              left: fade(
                _Centered(
                  child: switch (_page) {
                    _welcome => const _WelcomeText(),
                    _step1 => const _Step1(fold: true),
                    _ => const _Step2(fold: true),
                  },
                ),
              ),
              right: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  topBar,
                  Expanded(
                    child: fade(
                      Center(
                        child: switch (_page) {
                          _welcome => LayoutBuilder(
                            builder: (context, box) {
                              final w = math.min(box.maxWidth, box.maxHeight / 0.95);
                              return SizedBox(width: w, height: w * 0.95, child: const Ob0Animation());
                            },
                          ),
                          _step1 => const Ob1Animation(),
                          _ => const Ob2Animation(),
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: AppTokens.space4),
                  mainButton,
                ],
              ),
            ),
          ),
        ),
      );
    }

    return PopScope(
      // System back goes to the previous page.
      canPop: first,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _back();
      },
      child: Scaffold(
        backgroundColor: ZpAppIcon.background,
        body: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(AppTokens.space6, AppTokens.space2, AppTokens.space6, AppTokens.space4),
                child: Column(
                  children: [
                    topBar,
                    Expanded(
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 220),
                        layoutBuilder: (current, previous) => Stack(alignment: Alignment.topCenter, children: [...previous, ?current]),
                        child: KeyedSubtree(
                          key: ValueKey(_page),
                          child: switch (_page) {
                            _welcome => const _Welcome(),
                            _step1 => const _Centered(child: _Step1()),
                            _ => const _Centered(child: _Step2()),
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: AppTokens.space4),
                    mainButton,
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Back button, progress segments, "1 / 2".
class _TopBar extends StatelessWidget {
  const _TopBar({required this.step, required this.steps, required this.onBack});

  final int step;
  final int steps;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final s = S.of(context);
    return SizedBox(
      height: 44,
      child: Row(
        spacing: AppTokens.space3,
        children: [
          // 34pt slot; the 44pt back button reaches 10pt into the margin.
          SizedBox(
            width: 34,
            height: 44,
            child: onBack == null
                ? null
                : OverflowBox(
                    minWidth: 44,
                    maxWidth: 44,
                    alignment: Alignment.centerRight,
                    child: IconButton(onPressed: onBack, tooltip: s.back, color: t.ink, icon: _svgIcon('<path d="M15 5l-7 7 7 7"/>', 24, t.ink)),
                  ),
          ),
          Expanded(
            child: Semantics(
              label: s.onboardingStepLabel('${step + 1}', '$steps'),
              excludeSemantics: true,
              child: Row(
                spacing: 6,
                children: [
                  for (var i = 0; i < steps; i++)
                    Expanded(
                      child: Container(
                        height: 4,
                        decoration: BoxDecoration(color: i <= step ? t.accent : t.surface300, borderRadius: BorderRadius.circular(AppTokens.radiusFull)),
                      ),
                    ),
                ],
              ),
            ),
          ),
          ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 34),
            child: ExcludeSemantics(
              child: Text(
                s.onboardingStepCount('${step + 1}', '$steps'),
                textAlign: TextAlign.right,
                style: const TextStyle(fontSize: 13, height: 16 / 13, fontWeight: FontWeight.w600).merge(AppText.tabular).copyWith(color: t.inkMuted),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.title, required this.body, this.bold, this.large = false});

  /// Fold layout's left pane: a larger title.
  final bool large;

  final String title;
  final String body;

  /// Part of [body] drawn bold in ink (the address to open).
  final String? bold;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Column(
      children: [
        Semantics(
          header: true,
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: large
                ? TextStyle(fontSize: 32, height: 40 / 32, fontWeight: FontWeight.w700, letterSpacing: -0.64, color: t.ink)
                : TextStyle(fontSize: 26, height: 32 / 26, fontWeight: FontWeight.w700, letterSpacing: -0.52, color: t.ink),
          ),
        ),
        const SizedBox(height: AppTokens.space3),
        Text.rich(
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 16, height: 24 / 16, color: t.inkMuted),
          TextSpan(children: _spans(t.ink)),
        ),
        const SizedBox(height: AppTokens.space6),
      ],
    );
  }

  List<TextSpan> _spans(Color ink) {
    final b = bold;
    final i = b == null ? -1 : body.indexOf(b);
    if (b == null || i < 0) return [TextSpan(text: body)];
    return [
      TextSpan(text: body.substring(0, i)),
      TextSpan(
        text: b,
        style: TextStyle(color: ink, fontWeight: FontWeight.w600),
      ),
      TextSpan(text: body.substring(i + b.length)),
    ];
  }
}

/// A step's content, centred vertically between the progress bar and the
/// bottom button (tablets, short text); scrolls when it does not fit.
class _Centered extends StatelessWidget {
  const _Centered({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, box) {
        return SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: box.maxHeight),
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: AppTokens.space6),
                child: child,
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Welcome (OB-0): title on balanced lines with the sites in accent color, the
/// play/pause animation across the full screen width and four benefit chips
/// under it, the pair centred in the space left above the button.
class _Welcome extends StatelessWidget {
  const _Welcome();

  /// Brand names, not translated; non-breaking spaces keep them on one line.
  static const _platforms = 'YouTube\u00A0&\u00A0Netflix';

  static TextSpan titleSpan(BuildContext context) {
    final t = context.tokens;
    final title = S.of(context).onboardingWelcomeTitle(_platforms);
    final at = title.indexOf(_platforms);
    return TextSpan(
      children: at < 0
          ? [TextSpan(text: title)]
          : [
              TextSpan(text: title.substring(0, at)),
              TextSpan(
                text: _platforms,
                style: TextStyle(color: t.accentText),
              ),
              TextSpan(text: title.substring(at + _platforms.length)),
            ],
    );
  }

  /// English: the second sentence never breaks. Other languages wrap normally.
  static String bodyText(BuildContext context) {
    var body = S.of(context).onboardingWelcomeBody;
    if (Localizations.localeOf(context).languageCode == 'en') {
      final dot = body.indexOf('. ');
      if (dot >= 0) {
        body = body.substring(0, dot + 2) + body.substring(dot + 2).replaceAll(' ', '\u00A0');
      }
    }
    return body;
  }

  static Widget chipsOf(BuildContext context) {
    final s = S.of(context);
    final chips = [
      (Icons.bolt_rounded, s.onboardingBenefitSpeed),
      (Icons.repeat_rounded, s.onboardingBenefitAbLoop),
      (Icons.movie_outlined, s.onboardingBenefitFrameSeek),
      (Icons.skip_next_rounded, s.onboardingBenefitSkipAds),
    ];
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 8,
      runSpacing: 8,
      children: [for (final (icon, label) in chips) _BenefitChip(icon: icon, label: label)],
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final span = titleSpan(context);
    final body = bodyText(context);

    return LayoutBuilder(
      builder: (context, box) {
        // The stage reaches past the 24pt side margins to the screen edges.
        final fullWidth = box.maxWidth + 2 * AppTokens.space6;
        return Column(
          children: [
            const SizedBox(height: 28),
            Semantics(
              header: true,
              child: _BalancedText(
                span,
                maxWidth: box.maxWidth,
                style: TextStyle(fontSize: 26, height: 32 / 26, fontWeight: FontWeight.w700, letterSpacing: -0.52, color: t.ink),
              ),
            ),
            const SizedBox(height: AppTokens.space3),
            Text(
              body,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, height: 24 / 16, color: t.inkMuted),
            ),
            Expanded(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.only(top: AppTokens.space6),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Full screen width; on a short screen it shrinks (side
                      // padding) so the chips and the button always fit.
                      Flexible(
                        child: LayoutBuilder(
                          builder: (context, space) {
                            final w = math.min(fullWidth, space.maxHeight / 0.95);
                            return SizedBox(
                              height: w * 0.95,
                              child: OverflowBox(minWidth: w, maxWidth: w, child: const Ob0Animation()),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 10),
                      chipsOf(context),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

/// Welcome in the fold layout's left pane: the title, the line under it and
/// the benefit chips (the animation is in the right pane).
class _WelcomeText extends StatelessWidget {
  const _WelcomeText();

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return LayoutBuilder(
      builder: (context, box) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Semantics(
            header: true,
            child: _BalancedText(
              _Welcome.titleSpan(context),
              maxWidth: box.maxWidth,
              style: TextStyle(fontSize: 32, height: 40 / 32, fontWeight: FontWeight.w700, letterSpacing: -0.64, color: t.ink),
            ),
          ),
          const SizedBox(height: AppTokens.space4),
          Text(
            _Welcome.bodyText(context),
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, height: 24 / 16, color: t.inkMuted),
          ),
          const SizedBox(height: AppTokens.space6),
          _Welcome.chipsOf(context),
        ],
      ),
    );
  }
}

/// Benefit pill under the animation: 32pt high, icon + label.
class _BenefitChip extends StatelessWidget {
  const _BenefitChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Container(
      height: 32,
      padding: const EdgeInsets.only(left: 10, right: 12),
      decoration: BoxDecoration(
        color: t.surface100,
        borderRadius: BorderRadius.circular(AppTokens.radiusFull),
        border: Border.all(color: t.hairline),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 6,
        children: [
          Icon(icon, size: 14, color: t.accentText),
          Text(
            label,
            maxLines: 1,
            softWrap: false,
            style: TextStyle(fontSize: 13, height: 16 / 13, fontWeight: FontWeight.w500, color: t.ink),
          ),
        ],
      ),
    );
  }
}

/// Centred text whose lines are about the same length (CSS
/// `text-wrap: balance`): the narrowest width up to [maxWidth] that keeps
/// the line count. Measured here, not in a LayoutBuilder, so the scroll view
/// around it can ask for its height.
class _BalancedText extends StatelessWidget {
  const _BalancedText(this.span, {required this.style, required this.maxWidth});

  final InlineSpan span;
  final TextStyle style;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    // Measured with the same style the Text below resolves to.
    final painter = TextPainter(
      text: TextSpan(style: DefaultTextStyle.of(context).style.merge(style), children: [span]),
      textAlign: TextAlign.center,
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
    );
    int lines(double w) {
      painter.layout(maxWidth: w);
      return painter.computeLineMetrics().length;
    }

    final max = maxWidth;
    final count = lines(max);
    var width = max;
    if (count > 1) {
      // Never narrower than the longest unbreakable chunk (the site names).
      var lo = (painter.minIntrinsicWidth - 1).clamp(0.0, max).toDouble();
      var hi = max;
      while (hi - lo > 1) {
        final mid = (lo + hi) / 2;
        if (lines(mid) > count) {
          lo = mid;
        } else {
          hi = mid;
        }
      }
      width = hi.ceilToDouble();
    }
    painter.dispose();
    return Center(
      child: SizedBox(
        width: width,
        child: Text.rich(span, textAlign: TextAlign.center, style: style),
      ),
    );
  }
}

/// Step 1: open zappit.tv/get on the computer, or send the link there.
class _Step1 extends StatelessWidget {
  const _Step1({this.fold = false});

  /// Fold layout's left pane: the words and the share button; the
  /// animation is in the right pane.
  final bool fold;

  static const _host = 'zappit.tv/get';

  /// The link alone, so AirDrop opens it in the Mac's browser.
  Future<void> _share(BuildContext context) async {
    final box = context.findRenderObject() as RenderBox?;
    await SharePlus.instance.share(
      ShareParams(uri: Uri.parse(getExtensionUrl), sharePositionOrigin: box == null ? null : box.localToGlobal(Offset.zero) & box.size),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final s = S.of(context);
    return Column(
      children: [
        _Header(title: s.onboarding1Title, body: s.onboarding1Body(_host), bold: _host, large: fold),
        if (!fold) ...[const Ob1Animation(), const SizedBox(height: 40)],
        Builder(
          builder: (context) => ZpButton(
            label: s.onboardingShareLink,
            icon: _svgIcon('<path d="M12 15V3.5M7.5 8L12 3.5 16.5 8"/><path d="M5 12v6.5A2.5 2.5 0 0 0 7.5 21h9a2.5 2.5 0 0 0 2.5-2.5V12"/>', 20, t.ink),
            onPressed: () => _share(context),
          ),
        ),
      ],
    );
  }
}

/// Step 2: click the toolbar icon, scan the code. Text link when the icon is hidden.
class _Step2 extends StatelessWidget {
  const _Step2({this.fold = false});

  /// Fold layout's left pane: the words and the help link; the animation is
  /// in the right pane.
  final bool fold;

  @override
  Widget build(BuildContext context) {
    final s = S.of(context);
    return Column(
      children: [
        _Header(title: s.onboarding2Title, body: s.onboarding2Body, large: fold),
        if (!fold) const Ob2Animation(),
        SizedBox(height: (fold ? 0 : 20) - ZpTextLink.slop),
        // The Chrome / Edge / Safari fix lives in the FAQ (web view, rises from the bottom).
        ZpTextLink(
          label: s.onboardingIconHelp,
          semanticsLabel: s.onboardingIconHelpLabel,
          onTap: () => context.push(
            AppRoutes.webView,
            extra: WebViewArgs(title: s.faq, url: faqEntryUrl('toolbar-icon')),
          ),
        ),
      ],
    );
  }
}

/// Stroke icon from the design's SVG (24 viewBox).
Widget _svgIcon(String body, double size, Color color, {double strokeWidth = 2.2}) => SvgPicture.string(
  '<svg viewBox="0 0 24 24" fill="none" stroke="#000" stroke-width="$strokeWidth" stroke-linecap="round" stroke-linejoin="round">$body</svg>',
  width: size,
  height: size,
  colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
);
