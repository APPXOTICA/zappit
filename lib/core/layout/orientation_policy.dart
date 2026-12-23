import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:zappit/core/constants/dimensions.dart';

/// Phones stay in portrait; tablets and a foldable's inner screen turn freely
/// (portrait: the tablet column, landscape: the two-pane fold layout).
///
/// Decided by the physical screen, not the window: a narrow Split View window
/// on a tablet must not lock the tablet. Checked again when the screen changes
/// (folding or unfolding a phone). The OS ignores the lock where it doesn't
/// apply (iPad multitasking, Android multi-window).
class OrientationPolicy with WidgetsBindingObserver {
  OrientationPolicy._();

  static OrientationPolicy? _instance;
  bool? _phone;

  static Future<void> start() async {
    // iOS: `ZappitViewController` (ios/Runner/SceneDelegate.swift).
    if (_instance != null || defaultTargetPlatform == TargetPlatform.iOS) return;
    final policy = _instance = OrientationPolicy._();
    WidgetsBinding.instance.addObserver(policy);
    await policy._apply();
  }

  @override
  void didChangeMetrics() => _apply();

  Future<void> _apply() async {
    final view = PlatformDispatcher.instance.implicitView ?? PlatformDispatcher.instance.views.firstOrNull;
    if (view == null) return;
    final display = view.display;
    final physical = display.size.isEmpty ? view.physicalSize : display.size;
    final ratio = display.size.isEmpty ? view.devicePixelRatio : display.devicePixelRatio;
    if (physical.isEmpty || ratio <= 0) return;
    final phone = (physical / ratio).shortestSide < tabletBreakPoint;
    if (phone == _phone) return;
    _phone = phone;
    await SystemChrome.setPreferredOrientations(
      phone ? const [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown] : const [],
    );
  }
}
