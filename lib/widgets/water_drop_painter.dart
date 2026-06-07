import 'package:flutter/material.dart';

class WaterDropPainter extends CustomPainter {
  final double progress;

  WaterDropPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final dropPath = Path();
    dropPath.moveTo(w / 2, 0);
    dropPath.cubicTo(w * 0.9, h * 0.4, w, h * 0.65, w / 2, h * 0.95);
    dropPath.cubicTo(0, h * 0.65, w * 0.1, h * 0.4, w / 2, 0);
    dropPath.close();

    canvas.drawPath(dropPath, Paint()..color = Colors.white.withOpacity(0.3));

    canvas.save();
    canvas.clipPath(dropPath);
    final fillTop = h * (1 - progress);
    final fillPaint = Paint()
      ..shader = LinearGradient(
        colors: [const Color(0xFF0288D1), const Color(0xFF29B6F6)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Rect.fromLTWH(0, fillTop, w, h - fillTop));
    canvas.drawRect(Rect.fromLTWH(0, fillTop, w, h - fillTop), fillPaint);
    canvas.restore();

    canvas.drawPath(
      dropPath,
      Paint()
        ..color = Colors.white.withOpacity(0.7)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5,
    );
  }

  @override
  bool shouldRepaint(WaterDropPainter old) => old.progress != progress;
}
