import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'shake_widget.dart';

enum ButtonState { idle, correct, wrong }

class AnswerButtonWidget extends StatefulWidget {
  final String text;
  final bool isCorrect;
  final VoidCallback onTap;
  final Function(bool) onAnimationComplete;

  const AnswerButtonWidget({
    super.key,
    required this.text,
    required this.isCorrect,
    required this.onTap,
    required this.onAnimationComplete,
  });

  @override
  State<AnswerButtonWidget> createState() => _AnswerButtonWidgetState();
}

class _AnswerButtonWidgetState extends State<AnswerButtonWidget> {
  ButtonState _state = ButtonState.idle;
  final GlobalKey<SimpleShakeWidgetState> _shakeKey = GlobalKey();

  // Cores baseadas no estado
  Color get _buttonColor {
    switch (_state) {
      case ButtonState.correct:
        return const Color(0xFF4CAF50);
      case ButtonState.wrong:
        return const Color(0xFFF44336);
      case ButtonState.idle:
      return const Color(0xFF6A1B9A);
    }
  }

  void _handleTap() async {
    if (_state != ButtonState.idle) return;

    widget.onTap();

    if (widget.isCorrect) {
      setState(() => _state = ButtonState.correct);
      await Future.delayed(const Duration(milliseconds: 800));
      widget.onAnimationComplete(true); // Terminou animação de acerto
    } else {
      setState(() => _state = ButtonState.wrong);
      _shakeKey.currentState?.shake(); // Treme o botão
      // Aguarda o tremor e a cor vermelha
      await Future.delayed(const Duration(milliseconds: 800));
      // Volta ao normal
      if (mounted) {
        setState(() => _state = ButtonState.idle);
      }
      widget.onAnimationComplete(false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SimpleShakeWidget(
      key: _shakeKey,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: GestureDetector(
          onTap: _handleTap,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
            decoration: BoxDecoration(
              color: _buttonColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.black, width: 3),
              boxShadow: const [
                BoxShadow(color: Colors.black, offset: Offset(4, 4), blurRadius: 0)
              ],
            ),
            child: Text(
              widget.text.toUpperCase(),
              textAlign: TextAlign.center,
              style: GoogleFonts.pressStart2p(
                color: Colors.white,
                fontSize: 12,
                height: 1.5,
              ),
            ),
          ),
        ),
      ),
    );
  }
}