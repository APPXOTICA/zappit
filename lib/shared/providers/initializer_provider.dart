import 'package:zappit/core/barrel_files/riverpod_core.dart';
import 'package:zappit/core/providers/remote_config_instance_provider.dart';
import 'package:zappit/core/realtime/realtime_service.dart';
import 'package:zappit/features/auth/presentation/controllers/auth_state_provider.dart';
import 'package:zappit/features/purchase/purchase_service.dart';

part 'initializer_provider.g.dart';

@riverpod
Future<bool> initializer(Ref ref) async {
  // The anonymous account first: everything below needs a signed-in user.
  await AuthState.ensureSignedIn();
  await Future.wait([
    ref.read(remoteConfigInstanceProvider.future),
    ref.read(realtimeServiceProvider).init(),
    ref.read(purchaseServiceProvider).configure(),
  ]);
  return true;
}
