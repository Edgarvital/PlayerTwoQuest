import 'dart:async';
import 'package:flutter/material.dart';

// Define quem é o personagem para saber quais assets carregar
enum CharacterType { he, she }

class SoloCharacterWidget extends StatefulWidget {
  final CharacterType type;
  final double height;

  const SoloCharacterWidget({super.key, required this.type, this.height = 200});

  @override
  State<SoloCharacterWidget> createState() => _SoloCharacterWidgetState();
}

class _SoloCharacterWidgetState extends State<SoloCharacterWidget> {
  late String _currentImage;
  Timer? _blinkTimer;

  @override
  void initState() {
    super.initState();
    _currentImage = widget.type == CharacterType.he
        ? 'assets/images/neutral.png'
        : 'assets/images/she_neutral.png';

    _startBlinking();
  }

  @override
  void dispose() {
    _blinkTimer?.cancel();
    super.dispose();
  }

  void _startBlinking() {
    if(widget.type == CharacterType.she){
      _blinkTimer = Timer.periodic(const Duration(seconds: 3), (timer) async {
        if (!mounted) return;
        setState(() => _currentImage = 'assets/images/she_blink_1.png');
        await Future.delayed(const Duration(milliseconds: 150));
        if (!mounted) return;
        setState(() => _currentImage = 'assets/images/she_blink_2.png');
        await Future.delayed(const Duration(milliseconds: 150));
        if (!mounted) return;
        setState(() => _currentImage = 'assets/images/she_blink_1.png');
        await Future.delayed(const Duration(milliseconds: 150));
        if (!mounted) return;
        setState(() => _currentImage = 'assets/images/she_neutral.png');
      });
    }
    if(widget.type == CharacterType.he){
      _blinkTimer = Timer.periodic(const Duration(seconds: 3), (timer) async {
        if (!mounted) return;
        setState(() => _currentImage = 'assets/images/positive1.png');
        await Future.delayed(const Duration(milliseconds: 150));
        if (!mounted) return;
        setState(() => _currentImage = 'assets/images/positive2.png');
        await Future.delayed(const Duration(milliseconds: 150));
        if (!mounted) return;
        setState(() => _currentImage = 'assets/images/positive1.png');
        await Future.delayed(const Duration(milliseconds: 150));
        if (!mounted) return;
        setState(() => _currentImage = 'assets/images/neutral.png');
      });
    }

  }

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      _currentImage,
      height: widget.height,
      fit: BoxFit.contain,
      gaplessPlayback: true,
      filterQuality: FilterQuality.none,
      key: ValueKey(_currentImage),
    );
  }
}
