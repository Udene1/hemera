import 'package:flutter/material.dart';

class CustomWashingMachineIcon extends StatelessWidget {
  final double size;
  final Color color;

  const CustomWashingMachineIcon({
    super.key,
    this.size = 24.0,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: _WashingMachinePainter(color: color),
    );
  }
}

class _WashingMachinePainter extends CustomPainter {
  final Color color;
  _WashingMachinePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final strokePaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final fillPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    // Outer Machine Body
    final outerRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(size.width * 0.12, size.height * 0.08, size.width * 0.76, size.height * 0.84),
      Radius.circular(size.width * 0.12),
    );
    canvas.drawRRect(outerRect, strokePaint);

    // Control Panel Divider Line
    canvas.drawLine(
      Offset(size.width * 0.12, size.height * 0.30),
      Offset(size.width * 0.88, size.height * 0.30),
      strokePaint,
    );

    // Dials/Buttons
    canvas.drawCircle(Offset(size.width * 0.28, size.height * 0.19), size.width * 0.04, fillPaint);
    canvas.drawCircle(Offset(size.width * 0.42, size.height * 0.19), size.width * 0.04, fillPaint);

    // Center Drum Circle
    canvas.drawCircle(
      Offset(size.width * 0.5, size.height * 0.62),
      size.width * 0.20,
      strokePaint,
    );

    // Inner Glass Wave / Reflection
    final wavePath = Path();
    wavePath.addArc(
      Rect.fromCircle(center: Offset(size.width * 0.5, size.height * 0.62), radius: size.width * 0.14),
      -0.7,
      1.4,
    );
    canvas.drawPath(wavePath, strokePaint);
  }

  @override
  bool shouldRepaint(covariant _WashingMachinePainter oldDelegate) => oldDelegate.color != color;
}
