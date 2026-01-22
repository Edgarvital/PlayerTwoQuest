import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';
import '../../providers/proposal_provider.dart';
import '../../routes/routes_constants.dart';
import '../../utils/audio_manager.dart';
import '../widgets/heart_explosion_widget.dart';
import '../widgets/pixel_button_widget.dart';
import '../widgets/shake_widget.dart';
import '../widgets/solo_character_widget.dart';

class ProposalPage extends StatefulWidget {
  const ProposalPage({super.key});

  @override
  State<ProposalPage> createState() => _ProposalPageState();
}

class _ProposalPageState extends State<ProposalPage> {
  late ConfettiController _confettiController;
  final GlobalKey<SimpleShakeWidgetState> _shakeKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 3));
    AudioManager().stopBGM();
    AudioManager().playBGM(source: 'boss_fight.mp3');
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ProposalProvider(),
      child: Consumer<ProposalProvider>(
        builder: (context, proposalProvider, child) {
          final isVictory = proposalProvider.isVictory;

          return Scaffold(
            backgroundColor: Colors.transparent,
            body: AnimatedContainer(
              duration: const Duration(milliseconds: 1500),
              curve: Curves.easeInOut,
              color: proposalProvider.currentBackgroundColor,

              child: SimpleShakeWidget(
                key: _shakeKey,
                child: Stack(
                  children: [
                    SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          children: [
                            if (!isVictory) _buildBossHealthBar(proposalProvider),
                            const Gap(20),
                            SizedBox(
                              height: 250,
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  AnimatedAlign(
                                    duration: const Duration(milliseconds: 1000),
                                    curve: Curves.easeInOutBack,
                                    alignment: isVictory ? const Alignment(-0.25, 0) : const Alignment(-3.0, 0),
                                    child: const SoloCharacterWidget(
                                      type: CharacterType.he,
                                      height: 180,
                                    ),
                                  ),
                                  AnimatedAlign(
                                    duration: const Duration(milliseconds: 1000),
                                    curve: Curves.easeInOutBack,
                                    alignment: isVictory ? const Alignment(0.25, 0) : Alignment.center,
                                    child: Padding(
                                      padding: const EdgeInsets.only(top: 15),
                                      child: const SoloCharacterWidget(
                                        type: CharacterType.she,
                                        height: 165,
                                      ),
                                    ),
                                  ),
                                  AnimatedOpacity(
                                    duration: const Duration(milliseconds: 800),
                                    opacity: isVictory ? 1.0 : 0.0,
                                    child: GestureDetector(
                                      onTap: () {
                                        if (isVictory) {
                                          _confettiController.play();
                                        }
                                      },
                                      child: const Icon(Icons.favorite, color: Colors.redAccent, size: 50),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Gap(30),
                            _buildTypewriterText(proposalProvider),
                            const Spacer(),

                            if (!isVictory)
                              PixelButtonWidget(
                                label: 'ACEITAR (HIT ${proposalProvider.bossStage + 1}/3)',
                                color: Colors.green[700]!,
                                onPressed: () {
                                  context.read<ProposalProvider>().handleYesInteraction(
                                    onShakeUI: () => _shakeKey.currentState?.shake(),
                                    onVictoryUI: () => _confettiController.play(),
                                  );
                                },
                              ),

                            if (!isVictory) const SizedBox(height: 80),

                            if (isVictory) ...[
                              Text(
                                  "FIM DO JOGO. INÍCIO DO NAMORO",
                                  style: GoogleFonts.vt323(
                                      color: Colors.black54,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold
                                  )
                              ),
                              const Gap(20),
                              PixelButtonWidget(
                                label: 'RECOMEÇAR',
                                color: Colors.blueAccent[700]!,
                                onPressed: () {
                                  context.pushReplacement(
                                    RouteConstants.menuPath,
                                  );
                                },
                              ),
                            ],

                            const Gap(20),
                          ],
                        ),
                      ),
                    ),

                    if (!isVictory && proposalProvider.bossStage > 0)
                      _buildFleeingNoButton(context, proposalProvider),
                    HeartExplosionWidget(controller: _confettiController),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildFleeingNoButton(BuildContext context, ProposalProvider provider) {
    return AnimatedAlign(
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOut,
      alignment: provider.noBtnAlignment,
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Opacity(
          opacity: 0.8,
          child: PixelButtonWidget(
            label: 'RECUSAR',
            color: Colors.red[900]!,
            onPressed: () {
              context.read<ProposalProvider>().handleNoInteraction();
            },
          ),
        ),
      ),
    );
  }

  Widget _buildBossHealthBar(ProposalProvider provider) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(provider.luckyNumber, (index) {
        final isHit = index < provider.bossStage;
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Icon(
            Icons.favorite,
            color: isHit ? Colors.redAccent : Colors.grey[900],
            size: 32,
          ),
        );
      }),
    );
  }

  Widget _buildTypewriterText(ProposalProvider provider) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: Colors.black87,
          border: Border.all(color: Colors.redAccent.withOpacity(0.5)),
          borderRadius: BorderRadius.circular(12)),
      child: DefaultTextStyle(
        style: GoogleFonts.pressStart2p(
          color: provider.isVictory ? Colors.yellowAccent : Colors.white,
          fontSize: 13,
          height: 1.5,
        ),
        child: AnimatedTextKit(
          key: ValueKey(provider.bossStage),
          animatedTexts: [
            TypewriterAnimatedText(
              provider.stageTexts[provider.bossStage]!,
              textAlign: TextAlign.center,
              speed: const Duration(milliseconds: 50),
            ),
          ],
          isRepeatingAnimation: false,
          displayFullTextOnTap: true,
        ),
      ),
    );
  }
}