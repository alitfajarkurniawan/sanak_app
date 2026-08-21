import 'package:audioplayers/audioplayers.dart';
import 'package:flame_audio/flame_audio.dart';

class AppAudio {
  AppAudio._();

  static final Set<AudioPlayer> _players = <AudioPlayer>{};

  static void register(AudioPlayer player) {
    _players.add(player);
  }

  static void unregister(AudioPlayer player) {
    _players.remove(player);
  }

  static Future<void> stopAll() async {
    await Future.wait([
      ..._players.map((player) => player.stop()),
      FlameAudio.bgm.stop(),
    ]);
  }
}
