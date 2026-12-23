import Flutter
import UIKit

class SceneDelegate: FlutterSceneDelegate {

}

/// The root view controller (Main.storyboard). Phones and a folded foldable
/// stay in portrait; iPads and a foldable's inner screen turn freely.
///
/// iOS decides this here, not in Dart: Flutter's `setPreferredOrientations`
/// also sends `requestGeometryUpdate`, and that request outlives unfolding, so
/// the inner screen would show the app sideways until the device is rotated.
class ZappitViewController: FlutterViewController {
  /// Null on devices without a hinge.
  private var folded: Bool?

  override var supportedInterfaceOrientations: UIInterfaceOrientationMask {
    let portrait = folded ?? !hasLargeScreen
    return portrait ? [.portrait, .portraitUpsideDown] : .all
  }

  private var hasLargeScreen: Bool {
    if traitCollection.userInterfaceIdiom == .pad { return true }
    guard let screen = viewIfLoaded?.window?.windowScene?.screen else { return false }
    return min(screen.nativeBounds.width, screen.nativeBounds.height) / screen.nativeScale >= 600
  }

  override func viewDidLoad() {
    super.viewDidLoad()
    guard #available(iOS 27.1, *) else { return }
    view.addInteraction(UIHingeInteraction { [weak self] _, update in
      // Not `status`: it stays `.closed` until the hinge is about half open,
      // just before the screen changes.
      self?.hingeChanged(update.hinge.map { $0.angle < 0.05 })
    })
  }

  private func hingeChanged(_ folded: Bool?) {
    guard folded != self.folded else { return }
    self.folded = folded
    if #available(iOS 16.0, *) { setNeedsUpdateOfSupportedInterfaceOrientations() }
  }
}
