import 'package:audioplayers/audioplayers.dart';

class AudioManager {
  static final AudioManager _instance = AudioManager._internal();
  factory AudioManager() => _instance;

  AudioManager._internal() {
    // Configura o contexto de áudio na inicialização
    _setupAudioContext();
  }

  final AudioPlayer _bgmPlayer = AudioPlayer();
  // Para SFX de jogos, use o modo lowLatency para resposta rápida
  final AudioPlayer _sfxPlayer = AudioPlayer();

  Future<void> _setupAudioContext() async {
    // Define a configuração global para permitir mixagem de sons
    final AudioContext audioContext = AudioContext(
      android: AudioContextAndroid(
        isSpeakerphoneOn: true,
        stayAwake: true,
        contentType: AndroidContentType.music,
        usageType: AndroidUsageType.game,
        audioFocus: AndroidAudioFocus.none,
      ),
    );

    await AudioPlayer.global.setAudioContext(audioContext);
  }

  Future<void> playBGM({String? source}) async {
    await _bgmPlayer.setPlayerMode(PlayerMode.mediaPlayer);
    await _bgmPlayer.setReleaseMode(ReleaseMode.loop);
    await _bgmPlayer.setVolume(0.5);
    await _bgmPlayer.play(AssetSource(source != null ? 'audio/$source' : 'audio/menu_loop.mp3'));
  }

  Future<void> pauseBGM() async {
    await _bgmPlayer.pause();
  }

  Future<void> resumeBGM() async {
    await _bgmPlayer.resume();
  }

  Future<void> stopBGM() async {
    await _bgmPlayer.stop();
  }

  Future<void> playSFX(String fileName) async {
    if (_sfxPlayer.state != PlayerState.playing) {
      await _sfxPlayer.setPlayerMode(PlayerMode.lowLatency);
    }

    await _sfxPlayer.stop();
    await _sfxPlayer.setVolume(1.0);
    await _sfxPlayer.play(AssetSource('audio/$fileName'));
  }
}