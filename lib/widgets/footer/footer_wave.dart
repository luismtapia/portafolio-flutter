import 'package:flutter/material.dart';

class FooterWavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final path = Path();

    // Inicio desde la izquierda
    path.moveTo(0, size.height * 2);
    path.lineTo(0, 10);

    // Curva ascendente hacia el centro
    path.quadraticBezierTo(
      size.width * 0.25, size.height * 0.6,
      size.width * 0.5, size.height * 0.4,
    );

    // Curva descendente hacia la derecha
    path.quadraticBezierTo(
      size.width * 0.75, size.height * 0.6,
      size.width, 10,
    );

    // path.lineTo(size.width, 10);
    path.lineTo(size.width, size.height * 2);
    path.close();

    canvas.drawPath(path, paint);

    final circlePaint = Paint()
      ..color = Colors.red
      ..style = PaintingStyle.fill;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = 60.0; // Puedes ajustar este valor

    canvas.drawCircle(center, radius, circlePaint);

    // Rectángulo para el logo
    // final logoRect = Rect.fromCenter(
    //   center: Offset(size.width * 0.5, size.height * 0.4),
    //   width: 100,
    //   height: 40,
    // );
    //
    // final logoPaint = Paint()
    //   ..color = Colors.grey.shade300
    //   ..style = PaintingStyle.stroke;
    //
    // canvas.drawRect(logoRect, logoPaint);

  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}