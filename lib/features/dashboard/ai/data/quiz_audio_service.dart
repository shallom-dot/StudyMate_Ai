import 'package:audioplayers/audioplayers.dart';

class QuizAudioService {
  QuizAudioService._();

  static final AudioPlayer _player = AudioPlayer();

  static Future<void> correct() async {
    await _player.play(
      AssetSource("audio/correct.mp3"),
    );
  }

  static Future<void> wrong() async {
    await _player.play(
      AssetSource("audio/wrong.mp3"),
    );
  }

  static Future<void> complete() async {
    await _player.play(
      AssetSource("audio/complete.mp3"),
    );
  }
}