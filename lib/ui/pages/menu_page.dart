import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gap/gap.dart';

import '../../ui/widgets/character_scene_widget.dart';
import '../../routes/routes_constants.dart';
import '../../utils/audio_manager.dart';
import '../widgets/game_title_widget.dart';
import '../widgets/pixel_button_widget.dart';

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  CharacterState _characterState = CharacterState.neutral;
  Timer? _blinkTimer;

  @override
  void initState() {
    super.initState();
    AudioManager().playBGM();
    _startAutoBlink();
  }

  @override
  void dispose() {
    _blinkTimer?.cancel();
    super.dispose();
  }

  void _startAutoBlink() {
    _blinkTimer = Timer.periodic(const Duration(seconds: 5), (timer) {
      if (mounted && _characterState == CharacterState.neutral) {
        _triggerAnimation(CharacterState.correct);
      }
    });
  }

  void _triggerAnimation(CharacterState targetState) {
    if (_characterState == CharacterState.neutral) {
      setState(() {
        // if (targetState == CharacterState.correct) AudioManager().playSFX('happy.wav');
        _characterState = targetState;
      });
    }
  }
  void _onAnimationFinished() {
    if (mounted) {
      setState(() {
        _characterState = CharacterState.neutral;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Substituímos a cor chapada por um Gradiente para dar um visual "Premium"
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF2B2B2B), // Um pouco mais claro no topo
              Color(0xFF1A1A1A), // Bem escuro embaixo
            ],
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Gap(80),
                const GameTitleWidget(),
                const Gap(40),
                GestureDetector(
                  onTap: () => _triggerAnimation(CharacterState.correct),
                  child: SizedBox(
                    height: 300,
                    child: CharacterSceneWidget(
                      currentPhase: 1,
                      state: _characterState,
                      onAnimationFinished: _onAnimationFinished,
                      showConfetti: false,
                    ),
                  ),
                ),
                const Gap(40),
                PixelButtonWidget(
                  label: 'PRESS START',
                  onPressed: () {
                    _blinkTimer?.cancel();
                    context.go(RouteConstants.gamePath);
                  },
                ),
                const Gap(20),
                const Spacer(),
                Text(
                  "© 2026 Dev In Love Corp",
                  style: GoogleFonts.vt323(
                      color: Colors.white38,
                      fontSize: 16
                  ),
                ),
                const Gap(60),
              ],
            ),
          ),
        ),
      ),
    );
  }
}