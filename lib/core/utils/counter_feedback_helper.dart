import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/services.dart';
import 'package:vibration/vibration.dart';

import '../../features/ziker/domain/entities/Setting.dart';

/// Shared sound + haptic feedback service for ziker counting.
class CounterFeedbackHelper {
  CounterFeedbackHelper();

  final AudioPlayer _player = AudioPlayer();

  Future<void> onStep(Setting setting, {required bool completed}) async {
    if (setting.noisy) {
      try {
        await _player.stop();
        await _player.play(AssetSource('audio/light_button.mp3'));
      } catch (_) {}
    }

    if (setting.vibrate) {
      try {
        if (completed) {
          final hasVibrator = await Vibration.hasVibrator();
          if (hasVibrator) {
            await Vibration.vibrate(pattern: [0, 80, 60, 120]);
          } else {
            await HapticFeedback.mediumImpact();
          }
        } else {
          await HapticFeedback.lightImpact();
        }
      } catch (_) {}
    }
  }

  void dispose() {
    _player.dispose();
  }
}
