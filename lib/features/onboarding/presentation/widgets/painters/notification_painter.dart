import 'dart:math';

import 'package:flutter/material.dart';

class NotificationPainter extends CustomPainter {
  final Color primaryColor;
  final Color surfaceColor;
  final Color containerColor;

  NotificationPainter({
    required this.primaryColor,
    required this.surfaceColor,
    required this.containerColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double cx = size.width / 2;
    final double cy = size.height / 2;
    final double minDim = min(size.width, size.height);

    // ── OUTER CIRCLE ──
    canvas.drawCircle(
      Offset(cx, cy),
      minDim * 0.36,
      Paint()
        ..color = primaryColor.withValues(alpha: 0.12)
        ..strokeWidth = 1.0
        ..style = PaintingStyle.stroke,
    );

    // ── INNER FILLED CIRCLE ──
    canvas.drawCircle(
      Offset(cx, cy),
      minDim * 0.25,
      Paint()
        ..color = containerColor
        ..style = PaintingStyle.fill,
    );

    // ── BELL BODY ──
    const double bellHalfW = 22.0;
    final double bellTop = cy - 32;

    final Path bell = Path();
    bell.moveTo(cx, bellTop + 5);

    // Left side
    bell.cubicTo(
      cx - bellHalfW + 3,
      bellTop + 8,
      cx - bellHalfW,
      bellTop + 24,
      cx - bellHalfW,
      bellTop + 38,
    );
    bell.lineTo(cx - bellHalfW, bellTop + 44);

    // Bottom curve
    bell.quadraticBezierTo(cx, bellTop + 54, cx + bellHalfW, bellTop + 44);
    bell.lineTo(cx + bellHalfW, bellTop + 38);

    // Right side
    bell.cubicTo(
      cx + bellHalfW,
      bellTop + 24,
      cx + bellHalfW - 3,
      bellTop + 8,
      cx,
      bellTop + 5,
    );
    bell.close();
    canvas.drawPath(
      bell,
      Paint()
        ..color = primaryColor
        ..style = PaintingStyle.fill,
    );

    // ── BELL HANGER ──
    final hangerRect = RRect.fromLTRBR(
      cx - 4,
      bellTop - 5,
      cx + 4,
      bellTop + 4,
      const Radius.circular(4),
    );
    canvas.drawRRect(
      hangerRect,
      Paint()
        ..color = primaryColor
        ..style = PaintingStyle.fill,
    );

    // ── BELL CLAPPER ──
    canvas.drawCircle(
      Offset(cx, bellTop + 59),
      5.5,
      Paint()
        ..color = primaryColor
        ..style = PaintingStyle.fill,
    );

    // ── INNER WINDOW ──
    final windowRect = RRect.fromLTRBR(
      cx - 13,
      bellTop + 16,
      cx + 13,
      bellTop + 31,
      const Radius.circular(4),
    );
    canvas.drawRRect(
      windowRect,
      Paint()
        ..color = containerColor
        ..style = PaintingStyle.fill,
    );

    // ── NOTIFICATION ARCS ──
    final double arcOriginX = cx + 23;
    final double arcOriginY = cy - 7;

    final arcPaints = [
      Paint()
        ..color = primaryColor.withValues(alpha: 0.48)
        ..strokeWidth = 2.0
        ..style = PaintingStyle.stroke,
      Paint()
        ..color = primaryColor.withValues(alpha: 0.48)
        ..strokeWidth = 1.5
        ..style = PaintingStyle.stroke,
      Paint()
        ..color = primaryColor.withValues(alpha: 0.48)
        ..strokeWidth = 1.0
        ..style = PaintingStyle.stroke,
    ];

    final radii = [14.0, 21.0, 29.0];
    const double startAngle = -40 * pi / 180;
    const double sweepAngle = 80 * pi / 180;

    for (int i = 0; i < 3; i++) {
      final rect = Rect.fromCircle(
        center: Offset(arcOriginX, arcOriginY),
        radius: radii[i],
      );
      canvas.drawArc(rect, startAngle, sweepAngle, false, arcPaints[i]);
    }
  }

  @override
  bool shouldRepaint(covariant NotificationPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.surfaceColor != surfaceColor ||
      oldDelegate.containerColor != containerColor;
}
