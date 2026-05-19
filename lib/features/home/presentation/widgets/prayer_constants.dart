abstract class PrayerConstants {
  // ─── Sky Painter Constants ───
  static const double skyStarRadius = 1.5;
  static const double skyMoonAlphaStep = 0.12;
  static const double skyMoonBlurSigma = 8.0;
  static const double skySunDhuhrRayLong = 0.28;
  static const double skySunDhuhrRayShort = 0.18;
  static const double skySunDhuhrRayWidthLong = 2.5;
  static const double skySunDhuhrRayWidthShort = 1.2;
  static const double skySunHaloRadiusDhuhr = 0.45;
  static const double skySunHaloRadiusDefault = 0.35;
  static const double skySunFlareStrokeWidth = 0.5;

  // ─── Animation Durations ───
  static const Duration accordionTransition = Duration(milliseconds: 300);
  static const Duration quickToggleAnimation = Duration(milliseconds: 200);
  static const Duration skyPulseDuration = Duration(milliseconds: 2000);
}
