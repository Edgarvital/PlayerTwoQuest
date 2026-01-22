import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../utils/audio_manager.dart';

class PixelButtonWidget extends StatefulWidget {
  final String label;
  final VoidCallback onPressed;
  final Color color;

  const PixelButtonWidget({
    super.key,
    required this.label,
    required this.onPressed,
    this.color = const Color(0xFF6A1B9B),
  });

  @override
  State<PixelButtonWidget> createState() => _PixelButtonWidgetState();
}

class _PixelButtonWidgetState extends State<PixelButtonWidget> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 50),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.90).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails details) {
    AudioManager().playSFX('click_down.wav');
    _controller.forward();
  }

  void _onTapUp(TapUpDetails details) {
    AudioManager().playSFX('click_up.wav');
    _controller.reverse();
    widget.onPressed();
  }

  void _onTapCancel() {
    _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    const double borderRadiusValue = 12.0;

    return GestureDetector(
      onTapDown: _onTapDown,
      onTapUp: _onTapUp,
      onTapCancel: _onTapCancel,
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) => Transform.scale(
          scale: _scaleAnimation.value,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            decoration: BoxDecoration(
              color: widget.color,
              borderRadius: BorderRadius.circular(borderRadiusValue),
              border: Border.all(color: Colors.black, width: 4),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black,
                  offset: Offset(4, 4),
                  blurRadius: 0,
                ),
              ],
            ),
            child: Text(
              widget.label.toUpperCase(),
              style: GoogleFonts.pressStart2p(
                color: Colors.white,
                fontSize: 16,
              ),
            ),
          ),
        ),
      ),
    );
  }
}