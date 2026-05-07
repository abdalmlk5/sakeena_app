import 'package:flutter/material.dart';

class GeometricPatternPainter extends CustomPainter {
  final Color patternColor;
  final double opacity;

  GeometricPatternPainter({required this.patternColor, required this.opacity});

  @override
  void paint(Canvas canvas, Size size) {
    const double tileSize = 55.0;
    final paint = Paint()
      ..color = patternColor.withOpacity(opacity)
      ..strokeWidth = 0.6
      ..style = PaintingStyle.stroke;

    canvas.clipRect(Offset.zero & size);

    for (double y = -tileSize; y < size.height + tileSize; y += tileSize) {
      for (double x = -tileSize; x < size.width + tileSize; x += tileSize) {
        _drawHexagram(
          canvas,
          x + tileSize / 2,
          y + tileSize / 2,
          tileSize * 0.38,
          paint,
        );
      }
    }
  }

  void _drawHexagram(
    Canvas canvas,
    double cx,
    double cy,
    double side,
    Paint paint,
  ) {
    // Triangle 1 (pointing UP)
    final path1 = Path()
      ..moveTo(cx, cy - side)
      ..lineTo(cx + side * 0.866, cy + side * 0.5)
      ..lineTo(cx - side * 0.866, cy + side * 0.5)
      ..close();

    // Triangle 2 (pointing DOWN)
    final path2 = Path()
      ..moveTo(cx, cy + side)
      ..lineTo(cx + side * 0.866, cy - side * 0.5)
      ..lineTo(cx - side * 0.866, cy - side * 0.5)
      ..close();

    canvas.drawPath(path1, paint);
    canvas.drawPath(path2, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
