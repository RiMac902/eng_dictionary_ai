import 'dart:math';
import 'package:flutter/cupertino.dart';

class WondrousPatternBackground extends StatelessWidget {
  const WondrousPatternBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox.expand(
      child: CustomPaint(
        painter: _WondrousPatternPainter(),
      ),
    );
  }
}

class _WondrousPatternPainter extends CustomPainter {
  const _WondrousPatternPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;

    const baseColor = Color(0xFF0C0F14);
    const accentA = Color(0xFF1B2B3A);
    const accentB = Color(0xFF2B1E3A);
    const accentC = Color(0xFF123B34);

    final basePaint = Paint()..color = baseColor;
    canvas.drawRect(rect, basePaint);

    final gradient = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        accentA.withOpacity(0.65),
        baseColor,
        accentB.withOpacity(0.45),
      ],
      stops: const [0.0, 0.55, 1.0],
    );
    canvas.drawRect(
      rect,
      Paint()..shader = gradient.createShader(rect),
    );

    _drawGlow(canvas, size, Offset(size.width * 0.8, size.height * 0.2), size.width * 0.35, accentC.withOpacity(0.35));
    _drawGlow(canvas, size, Offset(size.width * 0.2, size.height * 0.85), size.width * 0.4, accentB.withOpacity(0.28));

    final linePaint = Paint()
      ..color = const Color(0xFFFFFFFF).withOpacity(0.04)
      ..strokeWidth = 1;
    final lineStep = 34.0;
    for (double x = -size.height; x < size.width + size.height; x += lineStep) {
      canvas.drawLine(
        Offset(x, 0),
        Offset(x + size.height, size.height),
        linePaint,
      );
    }

    final dotPaint = Paint()
      ..color = const Color(0xFFFFFFFF).withOpacity(0.08);
    final dotStep = 72.0;
    for (double y = 0; y < size.height + dotStep; y += dotStep) {
      final shift = ((y / dotStep).floor() % 2 == 0) ? 0.0 : dotStep / 2;
      for (double x = 0; x < size.width + dotStep; x += dotStep) {
        final radius = 1.2 + (sin((x + y) / 90) * 0.6).abs();
        canvas.drawCircle(
          Offset(x + shift, y),
          radius,
          dotPaint,
        );
      }
    }
  }

  void _drawGlow(Canvas canvas, Size size, Offset center, double radius, Color color) {
    final rect = Rect.fromCircle(center: center, radius: radius);
    final paint = Paint()
      ..shader = RadialGradient(
        colors: [
          color,
          color.withOpacity(0.0),
        ],
      ).createShader(rect);
    canvas.drawCircle(center, radius, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
