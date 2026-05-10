import 'dart:math' as math;

import 'package:flutter/material.dart';

class GeometricPatternPainter extends CustomPainter {
  final Color patternColor;
  final double opacity;

  GeometricPatternPainter({required this.patternColor, required this.opacity});

  @override
  void paint(Canvas canvas, Size size) {
    // Increased tile size for a more sophisticated look
    const double tileSize = 70.0;
    final paint = Paint()
      ..color = patternColor.withValues(alpha: opacity)
      ..strokeWidth = 0.7
      ..style = PaintingStyle.stroke;

    canvas.clipRect(Offset.zero & size);

    for (double y = 0; y < size.height + tileSize; y += tileSize) {
      for (double x = 0; x < size.width + tileSize; x += tileSize) {
        // Draw 8-pointed Islamic stars (Rub el Hizb)
        _drawIslamicStar(
          canvas,
          x + tileSize / 2,
          y + tileSize / 2,
          tileSize * 0.35,
          paint,
        );
      }
    }
  }

  void _drawIslamicStar(
    Canvas canvas,
    double cx,
    double cy,
    double side,
    Paint paint,
  ) {
    // An 8-pointed star can be drawn as two overlapping squares
    // Square 1
    final Rect rect1 = Rect.fromCenter(
      center: Offset(cx, cy),
      width: side * 2,
      height: side * 2,
    );
    canvas.drawRect(rect1, paint);

    // Square 2 (rotated 45 degrees)
    canvas.save();
    canvas.translate(cx, cy);
    canvas.rotate(math.pi / 4);
    final Rect rect2 = Rect.fromCenter(
      center: Offset.zero,
      width: side * 2,
      height: side * 2,
    );
    canvas.drawRect(rect2, paint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant GeometricPatternPainter oldDelegate) =>
      oldDelegate.patternColor != patternColor ||
      oldDelegate.opacity != opacity;
}
