/// Route paths.
abstract final class AppRoutes {
  static const loading = '/loading';
  /// First screen until this phone is paired: scan the extension's QR.
  static const pair = '/pair';
  /// The same QR screen as a modal while paired (More > Connect a browser).
  static const scan = '/scan';
  static const remote = '/remote';
  static const tabs = '/tabs';
  static const more = '/more';
  static const pro = '/pro';
  static const remoteSettings = '/remote-settings';
  static const webView = '/web';
  /// The same web view pushed from the right with a back button.
  static const webPage = '/web-page';
  /// First run, before the QR screen: install the extension, then scan.
  static const onboarding = '/onboarding';
  /// The onboarding from step 1, pushed by the QR screen's "How to install
  /// the extension" link (paired or not; Done goes back).
  static const installGuide = '/install-guide';
  static const supportedSites = '/supported-sites';
}
