import 'package:flutter/material.dart';
import 'dart:math';

class FallingDropsPainter extends CustomPainter {
  final double t;

  FallingDropsPainter(this.t);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white.withOpacity(0.35);
    final rng = Random(42);

    for (int i = 0; i < 8; i++) {
      final x = rng.nextDouble() * size.width;
      final startY = rng.nextDouble() * size.height * 0.3;
      final speed = 0.5 + rng.nextDouble() * 0.5;
      final y = (startY + (t * speed * size.height)) % size.height;
      final radius = 3 + rng.nextDouble() * 4;

      final path = Path();
      path.moveTo(x, y - radius * 1.5);
      path.cubicTo(x + radius, y - radius * 0.5, x + radius, y + radius * 0.5, x, y + radius);
      path.cubicTo(x - radius, y + radius * 0.5, x - radius, y - radius * 0.5, x, y - radius * 1.5);
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(FallingDropsPainter old) => old.t != t;
}
