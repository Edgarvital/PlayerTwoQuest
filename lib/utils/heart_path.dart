import 'dart:ui';

Path drawHeart(Size size) {
  final path = Path();
  // Começa no centro superior
  path.moveTo(size.width / 2, size.height / 5);

  path.cubicTo(
      5 * size.width / 14, 0,
      0, size.height / 15,
      size.width / 28, 2 * size.height / 5
  );

  path.cubicTo(
      size.width / 14, 2 * size.height / 3,
      3 * size.width / 7, 5 * size.height / 6,
      size.width / 2, size.height
  );

  path.cubicTo(
      4 * size.width / 7, 5 * size.height / 6,
      13 * size.width / 14, 2 * size.height / 3,
      27 * size.width / 28, 2 * size.height / 5
  );

  path.cubicTo(
      size.width, size.height / 15,
      9 * size.width / 14, 0,
      size.width / 2, size.height / 5
  );

  return path;
}