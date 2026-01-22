import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import '../../utils/heart_path.dart';

class HeartExplosionWidget extends StatefulWidget {
  final ConfettiController controller;

  const HeartExplosionWidget({super.key, required this.controller});

  @override
  State<HeartExplosionWidget> createState() => _HeartExplosionWidgetState();
}

class _HeartExplosionWidgetState extends State<HeartExplosionWidget> {
  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: ConfettiWidget(
        confettiController: widget.controller,
        blastDirectionality: BlastDirectionality.explosive,
        shouldLoop: false,
        colors: const [
          Colors.red,
          Colors.pinkAccent,
        ],
        createParticlePath: drawHeart,

        // Configurações para parecer uma "explosão" rápida
        emissionFrequency: 0.005, // Explode rápido
        numberOfParticles: 5, // Quantidade de corações
        gravity: 0.1, // Caem devagar
        minBlastForce: 5, // Velocidade mínima
        maxBlastForce: 15, // Velocidade máxima
        particleDrag: 1, // Resistência do ar
      ),
    );
  }
}