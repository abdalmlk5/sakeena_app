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

    // ── CIRCLE BORDER ──
    canvas.drawCircle(
      Offset(cx, cy),
      radius,
      Paint()
        ..color = primaryColor.withOpacity(0.6)
        ..strokeWidth = 1.5
        ..style = PaintingStyle.stroke,
    );

    // ── MOON on dark side ──
    final double moonCx = cx - radius * 0.45;
    final double moonCy = cy - radius * 0.1;
    canvas.drawCircle(
      Offset(moonCx, moonCy),
      10,
      Paint()
        ..color = primaryColor
        ..style = PaintingStyle.fill,
    );
    canvas.drawCircle(
      Offset(moonCx + 5, moonCy - 3),
      8,
      Paint()
        ..color = darkBgColor
        ..style = PaintingStyle.fill,
    );

    // ── SUN on light side ──
    final double sunCx = cx + radius * 0.45;
    final double sunCy = cy - radius * 0.1;
    canvas.drawCircle(
      Offset(sunCx, sunCy),
      9,
      Paint()
        ..color = primaryColor
        ..style = PaintingStyle.fill,
    );

    // Rays
    final rayPaint = Paint()
      ..color = primaryColor
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;

    for (int i = 0; i < 8; i++) {
      final double angle = i * pi / 4;
      const double innerR = 12.0;
      const double outerR = 17.0;
      final start = Offset(
        sunCx + cos(angle) * innerR,
        sunCy + sin(angle) * innerR,
      );
      final end = Offset(
        sunCx + cos(angle) * outerR,
        sunCy + sin(angle) * outerR,
      );
      canvas.drawLine(start, end, rayPaint);
    }

    // ── SELECTED MODE INDICATOR ──
    final highlightPaint = Paint()
      ..color = primaryColor
      ..strokeWidth = 2.5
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
    } else if (selectedMode == ThemeMode.system) {
      canvas.drawCircle(Offset(cx, cy), radius, highlightPaint);
    }
  }

  @override
  bool shouldRepaint(covariant ThemePainter oldDelegate) =>
      oldDelegate.selectedMode != selectedMode;
}
