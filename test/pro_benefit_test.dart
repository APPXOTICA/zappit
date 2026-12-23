import 'package:flutter_test/flutter_test.dart';
import 'package:zappit/core/storage/user_settings_repository.dart';
import 'package:zappit/features/remote/controllers/playback_math.dart';
import 'package:zappit/features/remote/controllers/remote_controller.dart';

/// The Pro benefit descriptions (`proFeature*Body` in the arb files) spell
/// out the free limits as words. If one of these changes, update the texts
/// in all 22 languages too.
void main() {
  test('free limits match the Pro benefit descriptions', () {
    expect(PlaybackMath.speedPresets.first, 0.5); // "from 0.5×"
    expect(PlaybackMath.speedPresets.last, 3.0); // "to 3×"
    expect(PlaybackMath.freeSpeeds, [1.0, 1.25]); // "Free includes 1× and 1.25×"
    expect(RemoteController.voiceBoostTrialSeconds, 10); // "10 seconds at a time"
    expect(RemoteController.freeLoopCount, 3); // Full Video Loop: "3 loops"
    expect(UserSettings.freeAbLoopCount, 3); // A-B Loop: "3 loops"
  });
}
