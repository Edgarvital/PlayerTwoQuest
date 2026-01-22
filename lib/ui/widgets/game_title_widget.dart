import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class GameTitleWidget extends StatefulWidget {
  const GameTitleWidget({super.key});

  @override
  State<GameTitleWidget> createState() => _GameTitleWidgetState();
}

class _GameTitleWidgetState extends State<GameTitleWidget>
    with SingleTickerProviderStateMixin {

  late AnimationController _idleController;
  late Animation<Offset> _idleAnimation;

  Key _typerKey = UniqueKey();

  @override
  void initState() {
    super.initState();
    _idleController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2), // Ajustei para 2s para ficar mais fluido
    );

    _idleAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: const Offset(0, -0.1), // Diminuí um pouco a amplitude para não pular tanto
    ).animate(CurvedAnimation(
      parent: _idleController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _idleController.dispose();
    super.dispose();
  }

  void _onTypeFinished() {
    _idleController.repeat(reverse: true);
  }

  void _resetAnimation() {
    // Para a animação de flutuar
    _idleController.stop();
    // Reseta a posição para o zero (centro)
    _idleController.reset();

    setState(() {
      // Trocar a Key destroi o widget antigo e cria um novo, reiniciando o Typewriter
      _typerKey = UniqueKey();
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _resetAnimation,
      behavior: HitTestBehavior.opaque, // Garante que o clique funcione na área toda
      child: SlideTransition(
        position: _idleAnimation,
        child: SizedBox(
          height: 100,
          // IgnorePointer impede que o AnimatedTextKit roube o clique
          child: IgnorePointer(
            child: DefaultTextStyle(
              style: GoogleFonts.pressStart2p(
                fontSize: 30,
                color: Colors.white,
                shadows: [
                  const Shadow(
                    blurRadius: 0,
                    color: Colors.deepPurpleAccent,
                    offset: Offset(4, 4),
                  ),
                ],
              ),
              child: AnimatedTextKit(
                key: _typerKey, // A mágica acontece aqui
                animatedTexts: [
                  TypewriterAnimatedText(
                    'PLAYER 2\nQUEST',
                    textAlign: TextAlign.center,
                    speed: const Duration(milliseconds: 150),
                    cursor: '_',
                  ),
                ],
                isRepeatingAnimation: false,
                onFinished: _onTypeFinished,
                displayFullTextOnTap: false,
                stopPauseOnTap: false,
              ),
            ),
          ),
        ),
      ),
    );
  }
}