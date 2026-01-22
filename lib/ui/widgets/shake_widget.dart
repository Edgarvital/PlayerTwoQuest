import 'package:flutter/material.dart';

class ShakeWidget extends StatefulWidget {
  final Widget child;
  final double shakeOffset; // O quanto vai mover para os lados (ex: 10 pixels)
  final int shakeCount; // Quantas vezes vai chacoalhar (ida e volta)
  final Duration duration; // Duração total do efeito

  // Key é necessária para acessar o estado e disparar a animação
  const ShakeWidget({
    Key? key,
    required this.child,
    this.shakeOffset = 10.0,
    this.shakeCount = 3,
    this.duration = const Duration(milliseconds: 400),
  }) : super(key: key);

  @override
  ShakeWidgetState createState() => ShakeWidgetState();
}

class ShakeWidgetState extends State<ShakeWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);

    // Cria uma animação que vai de -1 a 1 várias vezes (senóide)
    _anim = Tween<double>(begin: 0.0, end: 1.0).animate(CurvedAnimation(
      parent: _controller,
      // A curva 'elasticIn' ou 'sine' criam o efeito de vai-e-vem
      curve: Curves.elasticIn,
    ));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // Método público para disparar a animação de fora
  void shake() {
    _controller.reset();
    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _anim,
      builder: (context, child) {
        // A matemática da tremedeira:
        // O seno cria o movimento de onda (-1 a 1) baseado no progresso da animação.
        // Multiplicamos pelo número de chacoalhões e pelo offset em pixels.
        final sineValue =
        (DateTime.now().millisecondsSinceEpoch / widget.duration.inMilliseconds * widget.shakeCount * 2 * 3.14159);
        final offsetX = _anim.isAnimating ? widget.shakeOffset * (1 - _anim.value) * (sineValue % 2 > 1 ? 1 : -1) * 0.5 : 0.0;

        // Uma abordagem mais simples usando a animação elástica direta:
        final dx = _anim.value * widget.shakeOffset * 0.3;

        return Transform.translate(
          offset: Offset(dx, 0),
          child: widget.child,
        );
      },
    );
  }
}

// --- VERSÃO SIMPLIFICADA E MAIS EFICAZ PARA O SEU CASO ---
// Vamos usar uma sequência de Tweens para um shake mais controlado e "crocante".

class SimpleShakeWidget extends StatefulWidget {
  final Widget child;
  const SimpleShakeWidget({Key? key, required this.child}) : super(key: key);
  @override
  SimpleShakeWidgetState createState() => SimpleShakeWidgetState();
}

class SimpleShakeWidgetState extends State<SimpleShakeWidget> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _offsetAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );

    // Sequência de movimentos: Centro -> Esquerda -> Direita -> Esquerda -> Direita -> Centro
    _offsetAnimation = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0.0, end: -10.0), weight: 1),
      TweenSequenceItem(tween: Tween(begin: -10.0, end: 10.0), weight: 2),
      TweenSequenceItem(tween: Tween(begin: 10.0, end: -10.0), weight: 2),
      TweenSequenceItem(tween: Tween(begin: -10.0, end: 10.0), weight: 2),
      TweenSequenceItem(tween: Tween(begin: 10.0, end: 0.0), weight: 1),
    ]).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void shake() {
    _controller.reset();
    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _offsetAnimation,
      builder: (BuildContext context, Widget? child) {
        return Transform.translate(
          offset: Offset(_offsetAnimation.value, 0.0),
          child: widget.child,
        );
      },
    );
  }
}