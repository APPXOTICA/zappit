import 'package:zappit/core/barrel_files/localization.dart';
import 'package:zappit/core/barrel_files/riverpod_core.dart';
import 'package:zappit/core/barrel_files/ui_core.dart';
import 'package:zappit/features/connection/connection_controller.dart';
import 'package:zappit/shared/widgets/ds/ds.dart';

/// Remote and Tabs: "● Connected | Chrome · Mac", red while the browser (or
/// this phone) is offline. The phone has one browser, so the name stays.
class ConnectionStatusLine extends ConsumerWidget {
  const ConnectionStatusLine({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final connected = ref.watch(connectionStatusProvider.select((s) => s.isGreen));
    final browser = ref.watch(pairedBrowserLabelProvider);
    final s = S.of(context);
    return ZpConnectionStatus(
      connected: connected,
      stateLabel: connected ? s.connected : s.notConnected,
      deviceLabel: browser,
      semanticsLabel: browser == null
          ? (connected ? s.connected : s.notConnected)
          : (connected ? s.statusConnectedTo(browser) : s.statusNotConnectedTo(browser)),
    );
  }
}
