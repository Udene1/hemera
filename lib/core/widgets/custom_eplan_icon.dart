import 'package:flutter/material.dart';

class CustomEPlanSurpriseIcon extends StatelessWidget {
  final double size;
  final Color clocheColor;
  final Color sparkleColor;

  const CustomEPlanSurpriseIcon({
    super.key,
    this.size = 24.0,
    this.clocheColor = const Color(0xFF1D4ED8),
    this.sparkleColor = const Color(0xFFF59E0B),
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: _EPlanSurprisePainter(
        clocheColor: clocheColor,
        sparkleColor: sparkleColor,
      ),
    );
  }
}

class _EPlanSurprisePainter extends CustomPainter {
  final Color clocheColor;
  final Color sparkleColor;

  _EPlanSurprisePainter({
    required this.clocheColor,
    required this.sparkleColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final clochePaint = Paint()
      ..color = clocheColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.08
      ..strokeCap = StrokeCap.round;

    final fillPaint = Paint()
      ..color = clocheColor
      ..style = PaintingStyle.fill;

    final sparklePaint = Paint()
      ..color = sparkleColor
      ..style = PaintingStyle.fill;

    // 1. Sparkles (Surprise Stars on top)
    final starPath = Path();
    final sx = w * 0.5;
    final sy = h * 0.16;
    final r = w * 0.12;

    starPath.moveTo(sx, sy - r);
    starPath.quadraticBezierTo(sx, sy, sx + r, sy);
    starPath.quadraticBezierTo(sx, sy, sx, sy + r);
    starPath.quadraticBezierTo(sx, sy, sx - r, sy);
    starPath.quadraticBezierTo(sx, sy, sx, sy - r);
    starPath.close();
    canvas.drawPath(starPath, sparklePaint);

    // Mini star left
    canvas.drawCircle(Offset(w * 0.24, h * 0.26), w * 0.035, sparklePaint);
    // Mini star right
    canvas.drawCircle(Offset(w * 0.76, h * 0.22), w * 0.045, sparklePaint);

    // 2. Cloche Top Knob
    canvas.drawCircle(Offset(w * 0.5, h * 0.38), w * 0.07, fillPaint);

    // 3. Cloche Dome Path
    final domePath = Path();
    domePath.moveTo(w * 0.18, h * 0.72);
    domePath.cubicTo(
      w * 0.18,
      h * 0.42,
      w * 0.82,
      h * 0.42,
      w * 0.82,
      h * 0.72,
    );
    canvas.drawPath(domePath, clochePaint);

    // 4. Cloche Tray / Base Line
    canvas.drawLine(
      Offset(w * 0.14, h * 0.75),
      Offset(w * 0.86, h * 0.75),
      clochePaint,
    );

    // 5. Tray Bottom Rim
    canvas.drawLine(
      Offset(w * 0.08, h * 0.86),
      Offset(w * 0.92, h * 0.86),
      clochePaint..strokeWidth = w * 0.09,
    );
  }

  @override
  bool shouldRepaint(covariant _EPlanSurprisePainter oldDelegate) =>
      oldDelegate.clocheColor != clocheColor ||
      oldDelegate.sparkleColor != sparkleColor;
}
