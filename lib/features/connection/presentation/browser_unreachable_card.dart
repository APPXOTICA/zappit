import 'package:zappit/core/barrel_files/localization.dart';
import 'package:zappit/core/barrel_files/riverpod_core.dart';
import 'package:zappit/core/barrel_files/ui_core.dart';
import 'package:zappit/features/connection/connection_controller.dart';
import 'package:zappit/shared/widgets/ds/ds.dart';

/// Remote (on glass) and Tabs: the connected browser can't be reached (closed,
/// asleep), or this phone is offline. The fix is on the computer, so no
/// buttons (a new browser: More > Connect a new browser).
class BrowserUnreachableCard extends ConsumerWidget {
  const BrowserUnreachableCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final offline = ref.watch(connectionStatusProvider.select((s) => s.phase == ConnectionPhase.offline));
    return Center(
      child: ZpDialogCard(
        icon: Icons.link_off_rounded,
        iconColor: context.tokens.signalOff,
        title: offline ? S.of(context).youreOffline : S.of(context).cantReachBrowser,
        message: offline ? S.of(context).offlineMessage : S.of(context).noBrowserMessage,
        messageAlign: offline ? TextAlign.center : TextAlign.start,
      ),
    );
  }
}
