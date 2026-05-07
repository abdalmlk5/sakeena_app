import 'dart:math';

import 'package:flutter/material.dart';

class LocationPainter extends CustomPainter {
  final Color primaryColor;
  final Color surfaceColor;
  final Color containerColor;

  LocationPainter({
    required this.primaryColor,
    required this.surfaceColor,
    required this.containerColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double cx = size.width / 2;
    final double cy = size.height / 2;
    final double minDim = min(size.width, size.height);

    // ── OUTER DASHED RING ──
    final double outerRadius = minDim * 0.38;
    for (int i = 0; i < 24; i++) {
      final double startAngle = i * (15 * pi / 180);
      const double sweepAngle = 8 * pi / 180;
      final Rect rect = Rect.fromCircle(
        center: Offset(cx, cy),
        radius: outerRadius,
      );
      canvas.drawArc(
        rect,
        startAngle,
        sweepAngle,
        false,
        Paint()
          ..color = primaryColor.withValues(alpha: 0.20)
          ..strokeWidth = 1.0
          ..style = PaintingStyle.stroke,
      );
    }

    // ── SOLID MIDDLE RING ──
    canvas.drawCircle(
      Offset(cx, cy),
      minDim * 0.28,
      Paint()
        ..color = primaryColor.withValues(alpha: 0.15)
        ..strokeWidth = 0.5
        ..style = PaintingStyle.stroke,
    );

    // ── INNER FILLED CIRCLE ──
    canvas.drawCircle(
      Offset(cx, cy),
      minDim * 0.22,
      Paint()
        ..color = containerColor
        ..style = PaintingStyle.fill,
    );

    // ── MAP PIN ──
    final double pinCx = cx;
    final double pinTopY = cy - 36;
    const double pinHalfW = 22.0;
    const double arcRadius = pinHalfW;
    final double arcCenterY = pinTopY + arcRadius;

    final Path pin = Path();
    pin.addArc(
      Rect.fromCircle(center: Offset(pinCx, arcCenterY), radius: arcRadius),
      pi,
      pi,
    );
    pin.cubicTo(
      pinCx + pinHalfW,
      arcCenterY + 18,
      pinCx + 4,
      pinTopY + 65,
      pinCx,
      pinTopY + 68,
    );
    pin.cubicTo(
      pinCx - 4,
      pinTopY + 65,
      pinCx - pinHalfW,
      arcCenterY + 18,
      pinCx - pinHalfW,
      arcCenterY,
    );
    pin.close();
    canvas.drawPath(
      pin,
      Paint()
        ..color = primaryColor
        ..style = PaintingStyle.fill,
    );

    // INNER HOLE in pin
    canvas.drawCircle(
      Offset(pinCx, arcCenterY - 3),
      10.0,
      Paint()
        ..color = surfaceColor
        ..style = PaintingStyle.fill,
    );

    // ── CARDINAL DIRECTION INDICATORS (Diamonds) ──
    const double diamondSize = 5.0;
    final double textRadius = minDim * 0.46;
    final diamondPaint = Paint()
      ..color = primaryColor.withValues(alpha: 0.3)
      ..style = PaintingStyle.fill;

    final positions = [
      Offset(cx, cy - textRadius),
      Offset(cx, cy + textRadius),
      Offset(cx + textRadius, cy),
      Offset(cx - textRadius, cy),
    ];

    for (var pos in positions) {
      canvas.save();
      canvas.translate(pos.dx, pos.dy);
      canvas.rotate(pi / 4);
      canvas.drawRect(
        Rect.fromCenter(
          center: Offset.zero,
          width: diamondSize,
          height: diamondSize,
        ),
        diamondPaint,
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant LocationPainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.surfaceColor != surfaceColor ||
      oldDelegate.containerColor != containerColor;
}
