import 'dart:math';
import 'package:flutter/material.dart';
import '../utils/audio_manager.dart';

class ProposalProvider extends ChangeNotifier {
  int _bossStage = 0;
  final int _luckyNumber = 3;

  final List<Color> _bossStageColors = [
    const Color(0xFF1A0000),
    const Color(0xFF2E0219),
    const Color(0xFF120024),
  ];

  final Color _victoryColor = const Color(0xFFF8BBD0);

  Color get currentBackgroundColor {
    if (isVictory) return _victoryColor;

    if (bossStage < _bossStageColors.length) {
      return _bossStageColors[bossStage];
    }
    return _bossStageColors.first;
  }


  Alignment _noBtnAlignment = Alignment.bottomCenter;

  int get bossStage => _bossStage;
  int get luckyNumber => _luckyNumber;
  bool get isVictory => _bossStage == _luckyNumber;
  Alignment get noBtnAlignment => _noBtnAlignment;

  final Map<int, String> stageTexts = {
    0: "A ÚLTIMA QUEST!\n\nDeseja aceitar o pacto de se tornar minha Player 2?",
    1: "O NÚMERO DA SORTE É 3.\n\nFaltam duas confirmações para selar o destino. Tem certeza?",
    2: "CLÍMAX DA BATALHA!\n\nConfirme pela terceira vez para iniciar a nova jornada juntos!",
    3: "QUEST COMPLETA!\n\nAgora é oficial. Player 2 conectada com sucesso.\n\nEU TE AMO! <3",
  };

  void handleYesInteraction({required VoidCallback onShakeUI, required VoidCallback onVictoryUI}) {
    if (!isVictory) {
      AudioManager().playSFX('explosion.wav');
      onShakeUI();

      _bossStage++;
      notifyListeners();

      if (isVictory) {
        AudioManager().stopBGM();
        AudioManager().playBGM(source: 'maior_abandonado.mp3');
        onVictoryUI();
      }
    }
  }
  void handleNoInteraction() {
    if (_bossStage > 0 && !isVictory) {
      AudioManager().playSFX('click_down.wav');
      final random = Random();
      final x = (random.nextDouble() * 2) - 1; // -1 a 1
      final y = (random.nextDouble() * 2) - 1;
      _noBtnAlignment = Alignment(x, y);
      notifyListeners();
    }
  }
}