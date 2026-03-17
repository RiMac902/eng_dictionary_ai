import 'package:flutter/rendering.dart';

class CircularRevealClipper extends CustomClipper<Path> {
  final double fraction; // значення від 0.0 до 1.0
  final Offset center;   // центр кола (точка натискання)

  CircularRevealClipper({required this.fraction, required this.center});

  @override
  Path getClip(Size size) {
    // Обчислюємо максимальний радіус (відстань до найвіддаленішого кута екрана)
    double maxRadius = 1.2 * size.height + size.width; 
    double currentRadius = maxRadius * fraction;

    return Path()
      ..addOval(Rect.fromCircle(center: center, radius: currentRadius));
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => true;
}