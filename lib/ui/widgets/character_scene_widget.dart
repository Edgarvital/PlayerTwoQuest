import 'dart:async';
import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
// IMPORTANTE: Importe os seus novos widgets
import 'heart_explosion_widget.dart';
import 'shake_widget.dart'; // Usaremos o SimpleShakeWidget deste arquivo

enum CharacterState { neutral, correct, wrong }

class CharacterSceneWidget extends StatefulWidget {
  final int currentPhase;
  final CharacterState state;
  final VoidCallback onAnimationFinished;
  final showConfetti;

  const CharacterSceneWidget({
    super.key,
    required this.currentPhase,
    required this.state,
    required this.onAnimationFinished,
    this.showConfetti = true,
  });

  @override
  State<CharacterSceneWidget> createState() => _CharacterSceneWidgetState();
}

class _CharacterSceneWidgetState extends State<CharacterSceneWidget> {
  String _currentDisplayedImage = 'assets/images/neutral.png';
  bool _isAnimating = false;

  late ConfettiController _confettiController;
  final GlobalKey<SimpleShakeWidgetState> _shakeKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(milliseconds: 800));
  }

  @override
  void didUpdateWidget(CharacterSceneWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.state != CharacterState.neutral && !_isAnimating) {
      _runAnimationSequence(widget.state);
    }
  }

  @override
  void dispose() {
    // Não esqueça de descartar o controlador!
    _confettiController.dispose();
    super.dispose();
  }

  Future<void> _runAnimationSequence(CharacterState activeState) async {
    _isAnimating = true;
    if (activeState == CharacterState.correct) {
      if(widget.showConfetti){
        _confettiController.play();
      }
    } else if (activeState == CharacterState.wrong) {
      // Se errou: Chacoalha a cena!
      _shakeKey.currentState?.shake();
    }
    // ---------------------------------

    const path = 'assets/images/';
    const stepDuration = Duration(milliseconds: 150);

    String prefix = (activeState == CharacterState.correct) ? 'positive' : 'negative';

    final sequence = [
      '${prefix}1.png',
      '${prefix}2.png',
      '${prefix}1.png',
      'neutral.png'
    ];

    for (final imageName in sequence) {
      if (!mounted) return;
      setState(() {
        _currentDisplayedImage = path + imageName;
      });
      await Future.delayed(stepDuration);
    }

    _isAnimating = false;
    if (mounted) {
      widget.onAnimationFinished();
    }
  }

  String get _backgroundAsset {
    final phase = (widget.currentPhase < 1 || widget.currentPhase > 4) ? 1 : widget.currentPhase;
    return 'assets/images/background_$phase.jpg';
  }

  @override
  Widget build(BuildContext context) {
    // Envolvemos tudo no SimpleShakeWidget
    return SimpleShakeWidget(
      key: _shakeKey, // Conecta a Key para podermos chamar .shake()
      child: AspectRatio(
        aspectRatio: 1,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.white24, width: 2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.5),
                blurRadius: 10,
                offset: const Offset(0, 5),
              )
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Stack(
              fit: StackFit.expand,
              children: [
                // CAMADA 1: BACKGROUND
                Image.asset(
                  _backgroundAsset,
                  fit: BoxFit.cover,
                  gaplessPlayback: true,
                ),

                // CAMADA 2: PERSONAGEM
                Align(
                  alignment: Alignment.bottomCenter,
                  child: FractionallySizedBox(
                    heightFactor: 0.85,
                    child: Image.asset(
                      _currentDisplayedImage,
                      fit: BoxFit.contain,
                      gaplessPlayback: true,
                      filterQuality: FilterQuality.none,
                      key: ValueKey(_currentDisplayedImage),
                    ),
                  ),
                ),
                HeartExplosionWidget(controller: _confettiController),
              ],
            ),
          ),
        ),
      ),
    );
  }
}