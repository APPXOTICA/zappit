import 'dart:math' as math;

import 'package:go_router/go_router.dart';
import 'package:zappit/core/barrel_files/localization.dart';
import 'package:zappit/core/barrel_files/riverpod_core.dart';
import 'package:zappit/core/barrel_files/ui_core.dart';
import 'package:zappit/core/routes/app_routes.dart';
import 'package:zappit/features/onboarding/presentation/widgets/ob3_animation.dart';
import 'package:zappit/features/pairing/presentation/qr_scan_box.dart';
import 'package:zappit/shared/widgets/ds/ds.dart';

/// The QR screen (design OB-3). Two ways in, one layout:
/// - first screen until this phone is paired (replaces the sign-in screen);
///   the router moves on to the remote once it is. Opening the same QR with
///   the phone's camera app works too (`PairingWatcher`).
/// - [modal] while paired (More > Connect a browser): connects another
///   browser; an X closes it, and it closes itself once connected.
class PairPage extends ConsumerStatefulWidget {
  const PairPage({super.key, this.modal = false});

  final bool modal;

  @override
  ConsumerState<PairPage> createState() => _PairPageState();
}

class _PairPageState extends ConsumerState<PairPage> {
  void _close() => Navigator.of(context).maybePop();

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    final s = S.of(context);

    final closeButton = widget.modal
        ? IconButton(
            tooltip: s.close,
            onPressed: _close,
            icon: Icon(Icons.close_rounded, color: t.ink, size: 30),
          )
        : null;

    // Fold layout (design F-OB-3): title, toolbar animation, text and the
    // install link in the left pane; a square camera in the middle of the
    // right pane.
    if (context.isFold) {
      return Scaffold(
        backgroundColor: ZpAppIcon.background,
        body: SafeArea(
          left: false,
          right: false,
          child: Stack(
            children: [
              FoldSplit(
                top: AppTokens.space4,
                bottom: AppTokens.space6,
                gap: 64,
                side: 32,
                left: Center(
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Semantics(
                          header: true,
                          child: Text(
                            s.pairTitle,
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 32, height: 40 / 32, fontWeight: FontWeight.w700, letterSpacing: -0.64, color: t.ink),
                          ),
                        ),
                        const SizedBox(height: AppTokens.space8),
                        Ob3Animation(label: s.onboarding3AnimLabel),
                        const SizedBox(height: AppTokens.space6),
                        Text(
                          s.onboarding2Body,
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 16, height: 24 / 16, color: t.inkMuted),
                        ),
                        const SizedBox(height: AppTokens.space6),
                        ZpTextLink(label: s.pairHowToInstall, onTap: () => context.push(AppRoutes.installGuide)),
                      ],
                    ),
                  ),
                ),
                // The X (modal from More) heads the right pane, inside the
                // content area: in the screen's corner it sat under the
                // status bar / system gesture area and could not be tapped.
                right: Column(
                  children: [
                    if (closeButton != null) Align(alignment: AlignmentDirectional.topEnd, child: closeButton),
                    Expanded(
                      child: Center(
                        child: LayoutBuilder(
                          builder: (context, box) {
                            final side = math.min(box.maxWidth, box.maxHeight);
                            return SizedBox.square(
                              dimension: side,
                              child: QrScanBox(onConnected: widget.modal ? _close : null),
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }

    // Title, toolbar animation, text, room, camera at the bottom, link.
    return Scaffold(
      backgroundColor: ZpAppIcon.background,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(AppTokens.space6, AppTokens.space2, AppTokens.space6, AppTokens.space4),
              child: Column(
                children: [
                  SizedBox(
                    height: 44,
                    child: closeButton == null ? null : Align(alignment: AlignmentDirectional.centerEnd, child: closeButton),
                  ),
                  const SizedBox(height: 20),
                  Semantics(
                    header: true,
                    child: Text(
                      s.pairTitle,
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 26, height: 32 / 26, fontWeight: FontWeight.w700, letterSpacing: -0.52, color: t.ink),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Ob3Animation(label: s.onboarding3AnimLabel),
                  const SizedBox(height: AppTokens.space4),
                  Text(
                    s.onboarding2Body,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, height: 24 / 16, color: t.inkMuted),
                  ),
                  const SizedBox(height: 20),
                  // The room above the camera; a short screen shrinks the camera instead.
                  Expanded(
                    child: Align(
                      alignment: Alignment.center,
                      child: QrScanBox(onConnected: widget.modal ? _close : null),
                    ),
                  ),
                  const SizedBox(height: 20),
                  ZpTextLink(label: s.pairHowToInstall, onTap: () => context.push(AppRoutes.installGuide)),
                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
