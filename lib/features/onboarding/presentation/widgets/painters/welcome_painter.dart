import 'dart:math';

import 'package:flutter/material.dart';

class WelcomePainter extends CustomPainter {
  final Color primaryColor;
  final Color surfaceColor;
  final Color layerColor;

  WelcomePainter({
    required this.primaryColor,
    required this.surfaceColor,
    required this.layerColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double cx = size.width / 2;
    // final double cy = size.height / 2;

    // ── SOFT GLOW AT TOP-CENTER ──
    final glowPaint1 = Paint()
      ..color = layerColor.withValues(alpha: 0.5)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 50);
    canvas.drawCircle(Offset(cx, 0), size.width * 0.45, glowPaint1);

    final glowPaint2 = Paint()
      ..color = layerColor.withValues(alpha: 0.35)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 35);
    canvas.drawCircle(Offset(cx, 0), size.width * 0.28, glowPaint2);

    // ── CRESCENT MOON ──
    final Offset crescentCenter = Offset(cx, size.height * 0.20);
    const double outerRadius = 22.0;
    final paint = Paint()
      ..color = primaryColor.withValues(alpha: 0.90)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(crescentCenter, outerRadius, paint);

    final innerPaint = Paint()
      ..color = surfaceColor
      ..style = PaintingStyle.fill;
    final Offset innerCenter = Offset(
      crescentCenter.dx - 8,
      crescentCenter.dy - 5,
    );
    const double innerRadius = 17.0;
    canvas.drawCircle(innerCenter, innerRadius, innerPaint);

    // ── STAR DOT BESIDE CRESCENT ──
    canvas.drawCircle(
      Offset(cx + 28, size.height * 0.13),
      4.0,
      Paint()..color = primaryColor.withValues(alpha: 0.80),
    );

    // ── 6 SCATTERED SMALL DOTS ──
    final dots = [
      const Offset(0.13, 0.08),
      const Offset(0.25, 0.04),
      const Offset(0.75, 0.06),
      const Offset(0.87, 0.13),
      const Offset(0.60, 0.03),
      const Offset(0.40, 0.05),
    ];
    for (var dot in dots) {
      canvas.drawCircle(
        Offset(size.width * dot.dx, size.height * dot.dy),
        2.0,
        Paint()..color = primaryColor.withValues(alpha: 0.45),
      );
    }

    // ── MOSQUE SILHOUETTE ──
    final mosqueW = size.width * 0.65;
    final mosqueH = size.height * 0.48;
    final mosqueLeft = (size.width - mosqueW) / 2;
    final mosqueBottom = size.height * 0.96;
    final mosqueTop = mosqueBottom - mosqueH;

    final mosquePaint = Paint()
      ..color = layerColor
      ..style = PaintingStyle.fill;

    // A. MAIN DOME
    final domeRadius = mosqueW * 0.20;
    final domeCx = mosqueLeft + mosqueW / 2;
    final domeCy = mosqueTop + mosqueH * 0.22;
    final domeRect = Rect.fromCircle(
      center: Offset(domeCx, domeCy),
      radius: domeRadius,
    );
    canvas.drawArc(domeRect, pi, pi, true, mosquePaint);

    // B. MAIN BODY
    final body = Rect.fromLTRB(
      mosqueLeft + mosqueW * 0.30,
      domeCy,
      mosqueLeft + mosqueW * 0.70,
      mosqueTop + mosqueH * 0.84,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(body, const Radius.circular(2)),
      mosquePaint,
    );

    // C. LEFT MINARET
    final mW = mosqueW * 0.095;
    final mH = mosqueH * 0.72;
    final mLeft = mosqueLeft + mosqueW * 0.11;
    final mTop = mosqueTop + mosqueH * 0.12;
    canvas.drawRect(Rect.fromLTWH(mLeft, mTop, mW, mH), mosquePaint);

    // Left minaret pointed cap
    final apex = Offset(mLeft + mW / 2, mTop - mW * 0.9);
    final baseL = Offset(mLeft, mTop);
    final baseR = Offset(mLeft + mW, mTop);
    final triangle = Path()
      ..moveTo(apex.dx, apex.dy)
      ..lineTo(baseL.dx, baseL.dy)
      ..lineTo(baseR.dx, baseR.dy)
      ..close();
    canvas.drawPath(triangle, mosquePaint);

    // Left minaret mini crescent
    final crCx = mLeft + mW / 2;
    final crCy = apex.dy - 9;
    canvas.drawCircle(
      Offset(crCx, crCy),
      3.5,
      Paint()..color = primaryColor.withValues(alpha: 0.65),
    );
    canvas.drawCircle(
      Offset(crCx + 1.5, crCy - 1.5),
      2.5,
      Paint()..color = surfaceColor,
    );

    // D. RIGHT MINARET
    final mLeftRight = mosqueLeft + mosqueW * 0.795;
    canvas.drawRect(Rect.fromLTWH(mLeftRight, mTop, mW, mH), mosquePaint);

    final apexR = Offset(mLeftRight + mW / 2, mTop - mW * 0.9);
    final baseLR = Offset(mLeftRight, mTop);
    final baseRR = Offset(mLeftRight + mW, mTop);
    final triangleR = Path()
      ..moveTo(apexR.dx, apexR.dy)
      ..lineTo(baseLR.dx, baseLR.dy)
      ..lineTo(baseRR.dx, baseRR.dy)
      ..close();
    canvas.drawPath(triangleR, mosquePaint);

    final crCxR = mLeftRight + mW / 2;
    canvas.drawCircle(
      Offset(crCxR, crCy),
      3.5,
      Paint()..color = primaryColor.withValues(alpha: 0.65),
    );
    canvas.drawCircle(
      Offset(crCxR + 1.5, crCy - 1.5),
      2.5,
      Paint()..color = surfaceColor,
    );

    // E. BASE STEPS
    final stepPaint = Paint()
      ..color = layerColor
      ..style = PaintingStyle.fill;

    // Step 1
    final step1 = Rect.fromLTWH(
      cx - (mosqueW * 0.80) / 2,
      mosqueBottom - 6,
      mosqueW * 0.80,
      6,
    );
    canvas.drawRect(step1, stepPaint);
    // Step 2
    final step2 = Rect.fromLTWH(
      cx - (mosqueW * 0.65) / 2,
      step1.top - 5,
      mosqueW * 0.65,
      5,
    );
    canvas.drawRect(step2, stepPaint);
    // Step 3
    final step3 = Rect.fromLTWH(
      cx - (mosqueW * 0.50) / 2,
      step2.top - 4,
      mosqueW * 0.50,
      4,
    );
    canvas.drawRect(step3, stepPaint);
  }

  @override
  bool shouldRepaint(covariant WelcomePainter oldDelegate) =>
      oldDelegate.primaryColor != primaryColor ||
      oldDelegate.surfaceColor != surfaceColor ||
      oldDelegate.layerColor != layerColor;
}
