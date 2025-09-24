import 'package:flutter/material.dart';
import 'dart:math';

class MyPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Configura el pincel para el color azul y el grosor
    final paint = Paint()
      ..color = Colors.cyan
      ..strokeWidth = 3.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    // Obtén el centro del canvas
    final center = Offset(size.width / 2, size.height / 2);
    const radius = 100.0;

    // Dibuja el círculo exterior
    canvas.drawCircle(center, radius, paint);

    // Dibuja el círculo interior, por ejemplo, más pequeño
    canvas.drawCircle(center, radius - 30, paint);

    // Dibuja los arcos
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius + 20),
      -pi / 4, // ángulo de inicio
      pi / 2,  // barrido
      false,
      paint,
    );

    // Dibuja las líneas punteadas (ejemplo simplificado)
    final dottedPaint = Paint()
      ..color = Colors.cyan
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    const numberOfDots = 30;
    for (int i = 0; i < numberOfDots; i++) {
      final angle = (2 * pi / numberOfDots) * i;
      final startX = center.dx + (radius * 0.8) * cos(angle);
      final startY = center.dy + (radius * 0.8) * sin(angle);
      final endX = center.dx + (radius * 0.85) * cos(angle);
      final endY = center.dy + (radius * 0.85) * sin(angle);
      canvas.drawLine(Offset(startX, startY), Offset(endX, endY), dottedPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}