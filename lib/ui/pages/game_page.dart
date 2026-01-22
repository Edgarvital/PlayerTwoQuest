import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gap/gap.dart';
import 'package:player_2_quest/ui/widgets/pixel_button_widget.dart';
import 'package:provider/provider.dart';

import '../../routes/routes_constants.dart';
import '../../providers/game_provider.dart';
import '../widgets/answer_button_widget.dart';
import '../widgets/character_scene_widget.dart';
// Importe seu PixelButton aqui se criou em arquivo separado, ou cole a classe no final

class GamePage extends StatelessWidget {
  const GamePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => GameProvider()..initGame(),
      child: const _GameView(),
    );
  }
}

class _GameView extends StatelessWidget {
  const _GameView();

  @override
  Widget build(BuildContext context) {
    // Usamos watch para reconstruir quando mudar o estado
    final gameProvider = context.watch<GameProvider>();

    return Scaffold(
      backgroundColor: const Color(0xFF212121),
      body: SafeArea(
        child: Stack(
          children: [
            // CAMADA 1: O JOGO
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildProgressBar(gameProvider),
                  const Gap(20),
                  SizedBox(
                    height: 200,
                    child: CharacterSceneWidget(
                      currentPhase: gameProvider.currentPhase,
                      state: gameProvider.characterState,
                      onAnimationFinished: () {
                        context.read<GameProvider>().resetCharacterState();
                      },
                    ),
                  ),
                  const Gap(10),
                  // Área da Pergunta
                  Expanded(
                    flex: 2,
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.white24),
                      ),
                      child: Center(
                        child: DefaultTextStyle(
                          style: GoogleFonts.vt323(
                            fontSize: 24,
                            color: Colors.white,
                          ),
                          child: AnimatedTextKit(
                            // Key importante para resetar animação na troca de pergunta
                            key: ValueKey(gameProvider.currentQuestion.text),
                            animatedTexts: [
                              TypewriterAnimatedText(
                                gameProvider.currentQuestion.text,
                                textAlign: TextAlign.center,
                                speed: const Duration(milliseconds: 50),
                              ),
                            ],
                            isRepeatingAnimation: false,
                            displayFullTextOnTap: true,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const Gap(10),
                  // Área das Respostas
                  Expanded(
                    flex: 3,
                    child: AbsorbPointer(
                      absorbing: gameProvider.isInteractionLocked || gameProvider.showingTransition,
                      child: ListView.builder(
                        itemCount: gameProvider.currentQuestion.options.length,
                        physics: const AlwaysScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          final optionText = gameProvider.currentQuestion.options[index];
                          final isCorrectOption = index == gameProvider.currentQuestion.correctOptionIndex;

                          return AnswerButtonWidget(
                            key: ValueKey(optionText),
                            text: optionText,
                            isCorrect: isCorrectOption,
                            onTap: () {
                              context.read<GameProvider>().handleAnswerInteraction(isCorrectOption);
                            },
                            onAnimationComplete: (wasCorrect) {
                              // A lógica de navegação agora é interna do provider
                              // apenas chamamos o método. Se ele retornar algo crítico, lidamos.
                              context.read<GameProvider>().onAnimationComplete(wasCorrect);
                            },
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // CAMADA 2: TRANSITION OVERLAY
            if (gameProvider.showingTransition)
              _buildTransitionOverlay(context, gameProvider),
          ],
        ),
      ),
    );
  }

  Widget _buildTransitionOverlay(BuildContext context, GameProvider provider) {
    return Container(
      color: Colors.black.withOpacity(0.95), // Escurece quase tudo
      width: double.infinity,
      height: double.infinity,
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Texto animado da transição (ou texto completo se já foi "pulado")
          DefaultTextStyle(
            style: GoogleFonts.vt323(
              fontSize: 32,
              color: Colors.white,
              height: 1.5,
            ),
            child: provider.transitionTextComplete
                ? Text(
                    provider.transitionMessage,
                    textAlign: TextAlign.center,
                  )
                : AnimatedTextKit(
                    key: ValueKey(provider.transitionMessage),
                    animatedTexts: [
                      TypewriterAnimatedText(
                        provider.transitionMessage,
                        textAlign: TextAlign.center,
                        speed: const Duration(milliseconds: 70),
                        cursor: '_',
                      ),
                    ],
                    isRepeatingAnimation: false,
                    displayFullTextOnTap: true,
                    onFinished: () {
                      provider.markTransitionTextComplete();
                    },
                  ),
          ),
          const Gap(60),
          PixelButtonWidget(
            label: "CONTINUAR >",
            color: Colors.blueAccent,
            onPressed: () {
              final result = provider.handleContinuePressed();
              if (result == 2) {
                context.go(RouteConstants.proposalPath);
              }
              // result 0 = text just completed, result 1 = next level (UI rebuilds automatically)
            },
          ),
        ],
      ),
    );
  }

  Widget _buildProgressBar(GameProvider provider) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "PHASE ${provider.currentPhase}/4",
          style: GoogleFonts.pressStart2p(color: Colors.yellow, fontSize: 12),
        ),
        Text(
          "XP: ${provider.correctAnswersInPhase}/${provider.requiredAnswersToAdvance}",
          style: GoogleFonts.pressStart2p(color: Colors.white, fontSize: 12),
        ),
      ],
    );
  }
}