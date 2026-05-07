import 'dart:math';

import 'package:flutter/material.dart';

class ThemePainter extends CustomPainter {
  final Color primaryColor;
  final Color darkBgColor;
  final Color lightBgColor;
  final ThemeMode selectedMode;

  ThemePainter({
    required this.primaryColor,
    required this.darkBgColor,
    required this.lightBgColor,
    required this.selectedMode,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double cx = size.width / 2;
    final double cy = size.height / 2;
    final double radius = min(size.width, size.height) * 0.35;

    // ── CIRCLE SPLIT INTO DARK (LEFT) AND LIGHT (RIGHT) ──
    // Dark Left
    canvas.save();
    canvas.clipRect(Rect.fromLTWH(0, 0, cx, size.height));
    canvas.drawCircle(
      Offset(cx, cy),
      radius,
      Paint()
        ..color = darkBgColor
        ..style = PaintingStyle.fill,
    );
    canvas.restore();

    // Light Right
    canvas.save();
    canvas.clipRect(Rect.fromLTWH(cx, 0, size.width - cx, size.height));
    canvas.drawCircle(
      Offset(cx, cy),
      radius,
      Paint()
        ..color = lightBgColor
        ..style = PaintingStyle.fill,
    );
    canvas.restore();

    // ── SELECTED SIDE GLOW ──
    if (selectedMode != ThemeMode.system) {
      final isDarkSelected = selectedMode == ThemeMode.dark;
      final glowCx = isDarkSelected ? cx - radius * 0.45 : cx + radius * 0.45;
      final glowPaint = Paint()
        ..color = primaryColor.withValues(alpha: 0.15)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 20);
      canvas.drawCircle(
        Offset(glowCx, cy - radius * 0.1),
        radius * 0.4,
        glowPaint,
      );
    }

    // ── CIRCLE BORDER ──
    canvas.drawCircle(
      Offset(cx, cy),
      radius,
      Paint()
        ..color = primaryColor.withValues(alpha: 0.4)
        ..strokeWidth = 2.0
        ..style = PaintingStyle.stroke,
    );

    // ── MOON (Dark Side) ──
    final double moonCx = cx - radius * 0.45;
    final double moonCy = cy - radius * 0.1;
    _drawLuxMoon(canvas, Offset(moonCx, moonCy), 12, primaryColor, darkBgColor);

    // ── SUN (Light Side) ──
    final double sunCx = cx + radius * 0.45;
    final double sunCy = cy - radius * 0.1;
    _drawLuxSun(canvas, Offset(sunCx, sunCy), 10, primaryColor);

    // ── SELECTED MODE INDICATOR ──
    final highlightPaint = Paint()
      ..color = primaryColor
      ..strokeWidth = 3.0
      ..style = PaintingStyle.stroke;

    if (selectedMode == ThemeMode.dark) {
      canvas.save();
      canvas.clipRect(Rect.fromLTWH(0, 0, cx, size.height));
      canvas.drawCircle(Offset(cx, cy), radius, highlightPaint);
      canvas.restore();
    } else if (selectedMode == ThemeMode.light) {
      canvas.save();
      canvas.clipRect(Rect.fromLTWH(cx, 0, size.width - cx, size.height));
      canvas.drawCircle(Offset(cx, cy), radius, highlightPaint);
      canvas.restore();
    }
  }

  void _drawLuxMoon(
    Canvas canvas,
    Offset center,
    double radius,
    Color color,
    Color bg,
  ) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    // Main circle
    canvas.drawCircle(center, radius, paint);

    // Cut out
    canvas.drawCircle(
      Offset(center.dx + radius * 0.5, center.dy - radius * 0.3),
      radius * 0.9,
      Paint()
        ..color = bg
        ..style = PaintingStyle.fill,
    );

    // Small Sparkle Star
    _drawMiniStar(
      canvas,
      Offset(center.dx + radius * 0.2, center.dy - radius * 0.6),
      3,
      color,
    );
  }

  void _drawLuxSun(Canvas canvas, Offset center, double radius, Color color) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, radius, paint);

    final rayPaint = Paint()
      ..color = color
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round;

    for (int i = 0; i < 12; i++) {
      final double angle = i * pi / 6;
      final isLong = i % 2 == 0;
      final double innerR = radius + 4;
      final double outerR = radius + (isLong ? 10 : 6);

      final start = Offset(
        center.dx + cos(angle) * innerR,
        center.dy + sin(angle) * innerR,
      );
      final end = Offset(
        center.dx + cos(angle) * outerR,
        center.dy + sin(angle) * outerR,
      );
      canvas.drawLine(start, end, rayPaint);
    }
  }

  void _drawMiniStar(Canvas canvas, Offset center, double size, Color color) {
    final path = Path();
    for (int i = 0; i < 4; i++) {
      final angle = i * pi / 2;
      path.moveTo(center.dx + cos(angle) * size, center.dy + sin(angle) * size);
      path.lineTo(
        center.dx + cos(angle + pi) * size,
        center.dy + sin(angle + pi) * size,
      );
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.0,
    );
  }

  @override
  bool shouldRepaint(covariant ThemePainter oldDelegate) =>
      oldDelegate.selectedMode != selectedMode ||
      oldDelegate.primaryColor != primaryColor;
}
