import 'package:audioplayers/audioplayers.dart';

class AudioService {
  AudioService._();

  static final AudioService instance =
      AudioService._();

  final AudioPlayer _sfxPlayer = AudioPlayer();
  final AudioPlayer _musicPlayer = AudioPlayer();

  bool soundEnabled = true;
  bool musicEnabled = true;

  // -------------------
  // SOUND EFFECTS
  // -------------------

  Future<void> playClick() async {
    if (!soundEnabled) return;

    await _sfxPlayer.play(
      AssetSource('sounds/click.mp3'),
    );
  }

  Future<void> playMove() async {
    if (!soundEnabled) return;

    await _sfxPlayer.play(
      AssetSource('sounds/move.mp3'),
    );
  }

  Future<void> playWin() async {
    if (!soundEnabled) return;

    await _sfxPlayer.play(
      AssetSource('sounds/win.mp3'),
    );
  }

  // -------------------
  // BACKGROUND MUSIC
  // -------------------

  Future<void> startBackgroundMusic() async {
    if (!musicEnabled) return;

    await _musicPlayer.setReleaseMode(
      ReleaseMode.loop,
    );

    await _musicPlayer.play(
      AssetSource('sounds/background.mp3'),
    );
  }

  Future<void> stopBackgroundMusic() async {
    await _musicPlayer.stop();
  }

  Future<void> pauseBackgroundMusic() async {
    await _musicPlayer.pause();
  }

  Future<void> resumeBackgroundMusic() async {
    if (!musicEnabled) return;

    await _musicPlayer.resume();
  }

  // -------------------
  // SETTINGS
  // -------------------

  void setSoundEnabled(bool value) {
    soundEnabled = value;
  }

  void setMusicEnabled(bool value) {
    musicEnabled = value;
  }

  Future<void> dispose() async {
    await _sfxPlayer.dispose();
    await _musicPlayer.dispose();
  }
}