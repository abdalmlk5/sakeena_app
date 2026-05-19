import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:sakeena_app/core/utils/app_colors.dart';
import 'package:sakeena_app/features/home/presentation/widgets/prayer_constants.dart';

import '../../domain/entities/prayer_times_entity.dart';

class SkyPainter extends CustomPainter {
  final PrayerName? prayer;
  final double progress;
  final bool isDark;
  final bool isSunriseWindow;

  SkyPainter({
    required this.prayer,
    required this.progress,
    required this.isDark,
    this.isSunriseWindow = false,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final p = prayer;
    final Map<PrayerName?, List<Color>> skyColors = {
      PrayerName.fajr: AppColors.skyFajr,
      PrayerName.sunrise: AppColors.skySunrise,
      null: AppColors.skySunrise,
      PrayerName.dhuhr: AppColors.skyDhuhr,
      PrayerName.asr: AppColors.skyAsr,
      PrayerName.maghrib: AppColors.skyMaghrib,
      PrayerName.isha: AppColors.skyIsha,
    };

    List<Color> colors = skyColors[p] ?? skyColors[PrayerName.isha]!;

    if (isSunriseWindow) {
      colors = AppColors.skySunrise;
    }

    final gradient = LinearGradient(
      begin: Alignment.bottomCenter,
      end: Alignment.topCenter,
      colors: colors,
    );
    final rect = Offset.zero & size;
    canvas.drawRect(rect, Paint()..shader = gradient.createShader(rect));

    if (p == PrayerName.isha || p == PrayerName.fajr) {
      _drawStars(canvas, size, p!);
      _drawMoon(canvas, size, colors.first, p);
    }

    if (p == PrayerName.dhuhr ||
        p == PrayerName.asr ||
        p == PrayerName.sunrise ||
        isSunriseWindow ||
        p == null) {
      _drawSun(canvas, size, p);
    }

    _drawMosqueSilhouette(canvas, size);
  }

  void _drawStars(Canvas canvas, Size size, PrayerName prayer) {
    final starPaint = Paint()..style = PaintingStyle.fill;
    const starPositions = [
      (0.1, 0.05),
      (0.25, 0.12),
      (0.4, 0.03),
      (0.55, 0.08),
      (0.7, 0.15),
      (0.85, 0.04),
      (0.15, 0.22),
      (0.5, 0.18),
      (0.75, 0.25),
      (0.9, 0.10),
      (0.35, 0.28),
      (0.62, 0.32),
    ];
    for (final pos in starPositions) {
      canvas.drawCircle(
        Offset(size.width * pos.$1, size.height * pos.$2),
        PrayerConstants.skyStarRadius,
        starPaint..color = AppColors.skyStar,
      );
    }
  }

  void _drawMoon(Canvas canvas, Size size, Color bgColor, PrayerName? prayer) {
    final isFajr = prayer == PrayerName.fajr;
    final moonX = size.width * (isFajr ? 0.3 : 0.7);
    final moonY = size.height * 0.18;
    final moonR = size.width * 0.06;

    final moonPath = Path.combine(
      PathOperation.difference,
      Path()
        ..addOval(Rect.fromCircle(center: Offset(moonX, moonY), radius: moonR)),
      Path()..addOval(
        Rect.fromCircle(
          center: Offset(
            moonX + (isFajr ? -moonR * 0.5 : moonR * 0.5),
            moonY - 5,
          ),
          radius: moonR * 0.95,
        ),
      ),
    );

    for (int i = 3; i >= 1; i--) {
      canvas.drawPath(
        moonPath,
        Paint()
          ..color = AppColors.moon.withValues(
            alpha: PrayerConstants.skyMoonAlphaStep * i,
          )
          ..maskFilter = MaskFilter.blur(
            BlurStyle.normal,
            i * PrayerConstants.skyMoonBlurSigma,
          ),
      );
    }

    canvas.drawPath(
      moonPath,
      Paint()
        ..color = AppColors.moon
        ..maskFilter = const MaskFilter.blur(BlurStyle.inner, 1.0),
    );
  }

  void _drawSun(Canvas canvas, Size size, PrayerName? prayer) {
    double sunX = size.width * 0.5;
    double sunY = size.height * 0.08;
    double sunR = size.width * 0.035;

    final isDhuhr = prayer == PrayerName.dhuhr;

    final haloPaint = Paint()
      ..shader =
          RadialGradient(
            colors: [
              AppColors.sunInner.withValues(alpha: isDhuhr ? 0.2 : 0.12),
              AppColors.sunOuter.withValues(alpha: 0.05),
              Colors.transparent,
            ],
          ).createShader(
            Rect.fromCircle(
              center: Offset(sunX, sunY),
              radius:
                  size.width *
                  (isDhuhr
                      ? PrayerConstants.skySunHaloRadiusDhuhr
                      : PrayerConstants.skySunHaloRadiusDefault),
            ),
          );

    canvas.drawCircle(
      Offset(sunX, sunY),
      size.width *
          (isDhuhr
              ? PrayerConstants.skySunHaloRadiusDhuhr
              : PrayerConstants.skySunHaloRadiusDefault),
      haloPaint,
    );

    if (isDhuhr) {
      for (int i = 0; i < 12; i++) {
        final double rayLength = (i % 2 == 0)
            ? size.height * PrayerConstants.skySunDhuhrRayLong
            : size.height * PrayerConstants.skySunDhuhrRayShort;
        final double rayWidth = (i % 2 == 0)
            ? PrayerConstants.skySunDhuhrRayWidthLong
            : PrayerConstants.skySunDhuhrRayWidthShort;

        final rayPaint = Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.sunCore.withValues(alpha: 0.18),
              AppColors.sunCore.withValues(alpha: 0.0),
            ],
          ).createShader(Rect.fromLTWH(-rayWidth / 2, 0, rayWidth, rayLength));

        canvas.save();
        canvas.translate(sunX, sunY);
        canvas.rotate(i * math.pi / 6);
        canvas.drawRect(
          Rect.fromLTWH(-rayWidth / 2, sunR + 12, rayWidth, rayLength),
          rayPaint,
        );
        canvas.restore();
      }
      _drawSubtleFlare(canvas, sunX, sunY, sunR);
    }

    canvas.drawCircle(
      Offset(sunX, sunY),
      sunR,
      Paint()
        ..color = AppColors.sunCore.withValues(alpha: isDhuhr ? 0.6 : 0.3)
        ..maskFilter = const MaskFilter.blur(BlurStyle.inner, 2.0),
    );
  }

  void _drawSubtleFlare(Canvas canvas, double x, double y, double r) {
    canvas.drawCircle(
      Offset(x, y),
      r * 2.2,
      Paint()
        ..color = AppColors.sunCore.withValues(alpha: 0.03)
        ..style = PaintingStyle.stroke
        ..strokeWidth = PrayerConstants.skySunFlareStrokeWidth,
    );
  }

  void _drawMosqueSilhouette(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.mosqueSilhouette
      ..style = PaintingStyle.fill;

    final w = size.width;
    final h = size.height;

    canvas.drawRect(Rect.fromLTWH(w * 0.2, h * 0.78, w * 0.6, h * 0.22), paint);

    canvas.drawArc(
      Rect.fromCenter(
        center: Offset(w * 0.5, h * 0.78),
        width: w * 0.4,
        height: w * 0.3,
      ),
      math.pi,
      math.pi,
      true,
      paint,
    );

    _drawClassicMinaret(canvas, w * 0.15, h, paint);
    _drawClassicMinaret(canvas, w * 0.85, h, paint);
  }

  void _drawClassicMinaret(Canvas canvas, double x, double h, Paint paint) {
    final mW = 22.0;
    final mH = h * 0.45;
    canvas.drawRect(Rect.fromLTWH(x - mW / 2, h - mH, mW, mH), paint);

    canvas.drawRect(
      Rect.fromLTWH(x - (mW + 4) / 2, h - mH - 10, mW + 4, 6),
      paint,
    );

    final path = Path()
      ..moveTo(x, h - mH - 35)
      ..lineTo(x - mW / 2, h - mH - 10)
      ..lineTo(x + mW / 2, h - mH - 10)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant SkyPainter oldDelegate) =>
      oldDelegate.prayer != prayer ||
      oldDelegate.progress != progress ||
      oldDelegate.isSunriseWindow != isSunriseWindow;
}
