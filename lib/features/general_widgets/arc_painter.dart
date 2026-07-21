import 'package:flutter/material.dart';

class ArcPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: .35)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    _drawArc(
      canvas,
      paint,
      size,
      size.width * .15,
      size.width * .30,
    );


    _drawArc(
      canvas,
      paint,
      size,
      size.width * .85,
      size.width * .70,
    );
  }

  void _drawArc(
    Canvas canvas,
    Paint paint,
    Size size,
    double endX,
    double controlX,
  ) {
    final path = Path();

    path.moveTo(size.width / 2, size.height);

    path.quadraticBezierTo(
      controlX,
      size.height * .15,
      endX,
      0,
    );

    const dash = 4.0;
    const gap = 6.0;

    for (final metric in path.computeMetrics()) {
      double distance = 25;

      while (distance < metric.length) {
        canvas.drawPath(
          metric.extractPath(
            distance,
            distance + dash,
          ),
          paint,
        );

        distance += dash + gap;
      }
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}