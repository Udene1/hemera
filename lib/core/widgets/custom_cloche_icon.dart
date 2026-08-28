import 'package:flutter/material.dart';

class CustomClocheIcon extends StatelessWidget {
  final double size;
  final Color color;

  const CustomClocheIcon({
    super.key,
    this.size = 24.0,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: _ClocheIconPainter(color: color),
    );
  }
}

class _ClocheIconPainter extends CustomPainter {
  final Color color;
  _ClocheIconPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    // Top Handle Knob
    canvas.drawCircle(Offset(size.width / 2, size.height * 0.16), size.width * 0.08, paint);

    // Domed Cloche Lid
    final domePath = Path();
    domePath.moveTo(size.width * 0.1, size.height * 0.82);
    domePath.cubicTo(
      size.width * 0.1, size.height * 0.38,
      size.width * 0.25, size.height * 0.24,
      size.width * 0.5, size.height * 0.24,
    );
    domePath.cubicTo(
      size.width * 0.75, size.height * 0.24,
      size.width * 0.9, size.height * 0.38,
      size.width * 0.9, size.height * 0.82,
    );
    domePath.close();
    canvas.drawPath(domePath, paint);

    // Serving Platter Base
    final baseRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        size.width * 0.04,
        size.height * 0.86,
        size.width * 0.92,
        size.height * 0.09,
      ),
      Radius.circular(size.width * 0.04),
    );
    canvas.drawRRect(baseRect, paint);
  }

  @override
  bool shouldRepaint(covariant _ClocheIconPainter oldDelegate) => oldDelegate.color != color;
}
