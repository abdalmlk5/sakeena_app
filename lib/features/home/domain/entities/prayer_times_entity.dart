import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:sakeena_app/core/utils/app_assets.dart';
import 'package:sakeena_app/core/utils/app_strings.dart';

enum PrayerName { fajr, sunrise, dhuhr, asr, maghrib, isha }

extension PrayerNameX on PrayerName {
  String get name {
    switch (this) {
      case PrayerName.fajr:
        return AppStrings.homeFajr;
      case PrayerName.sunrise:
        return AppStrings.homeSunrise;
      case PrayerName.dhuhr:
        return AppStrings.homeDhuhr;
      case PrayerName.asr:
        return AppStrings.homeAsr;
      case PrayerName.maghrib:
        return AppStrings.homeMaghrib;
      case PrayerName.isha:
        return AppStrings.homeIsha;
    }
  }

  IconData get icon {
    switch (this) {
      case PrayerName.fajr:
        return AppIcons.fajrIcon;
      case PrayerName.sunrise:
        return AppIcons.sunriseIcon;
      case PrayerName.dhuhr:
        return AppIcons.dhuhrIcon;
      case PrayerName.asr:
        return AppIcons.asrIcon;
      case PrayerName.maghrib:
        return AppIcons.maghribIcon;
      case PrayerName.isha:
        return AppIcons.ishaIcon;
    }
  }
}

class PrayerDisplayInfo {
  final PrayerName prayer;
  final bool isCountingUp; // true = مضى (Elapsed), false = متبقي (Remaining)
  final bool isSunriseWindow; // هل نحن في وقت الشروق/الضحى؟
  final Duration duration;
  final DateTime targetTime;
  final String label;
  final double progress;

  PrayerDisplayInfo({
    required this.prayer,
    required this.isCountingUp,
    required this.isSunriseWindow,
    required this.duration,
    required this.targetTime,
    required this.label,
    required this.progress,
  });
}

class PrayerTimesEntity extends Equatable {
  final DateTime fajr;
  final DateTime sunrise;
  final DateTime dhuhr;
  final DateTime asr;
  final DateTime maghrib;
  final DateTime isha;
  final DateTime date;
  final String hijriDate; // Arabic: "١٤ رجب ١٤٤٦"
  final String hijriDateEn; // English: "14 Rajab 1446"
  final double latitude;
  final double longitude;
  final String cityName;
  final int calculationMethod;

  const PrayerTimesEntity({
    required this.fajr,
    required this.sunrise,
    required this.dhuhr,
    required this.asr,
    required this.maghrib,
    required this.isha,
    required this.date,
    required this.hijriDate,
    required this.hijriDateEn,
    required this.latitude,
    required this.longitude,
    required this.cityName,
    required this.calculationMethod,
  });

  DateTime getPrayerTime(PrayerName p) {
    switch (p) {
      case PrayerName.fajr:
        return fajr;
      case PrayerName.sunrise:
        return sunrise;
      case PrayerName.dhuhr:
        return dhuhr;
      case PrayerName.asr:
        return asr;
      case PrayerName.maghrib:
        return maghrib;
      case PrayerName.isha:
        return isha;
    }
  }

  PrayerName? getCurrentPrayer([DateTime? now]) {
    final effectiveNow = now ?? DateTime.now();
    final prayers = [
      (PrayerName.fajr, fajr),
      (PrayerName.dhuhr, dhuhr),
      (PrayerName.asr, asr),
      (PrayerName.maghrib, maghrib),
      (PrayerName.isha, isha),
    ];

    for (final entry in prayers) {
      final time = entry.$2;
      final windowEnd = time.add(const Duration(minutes: 30));
      if ((effectiveNow.isAfter(time) || effectiveNow.isAtSameMomentAs(time)) &&
          effectiveNow.isBefore(windowEnd)) {
        return entry.$1;
      }
    }
    return null;
  }

  PrayerName getNextPrayer([DateTime? now]) {
    final effectiveNow = now ?? DateTime.now();

    if (effectiveNow.isBefore(fajr)) {
      return PrayerName.fajr;
    }
    if (effectiveNow.isBefore(sunrise)) {
      return PrayerName.sunrise;
    }
    if (effectiveNow.isBefore(dhuhr)) {
      return PrayerName.dhuhr;
    }
    if (effectiveNow.isBefore(asr)) {
      return PrayerName.asr;
    }
    if (effectiveNow.isBefore(maghrib)) {
      return PrayerName.maghrib;
    }
    if (effectiveNow.isBefore(isha)) {
      return PrayerName.isha;
    }

    return PrayerName.fajr; // Tomorrow
  }

  DateTime getNextPrayerTime([DateTime? now]) {
    final effectiveNow = now ?? DateTime.now();
    final next = getNextPrayer(effectiveNow);
    final time = getPrayerTime(next);
    if (next == PrayerName.fajr && effectiveNow.isAfter(isha)) {
      return time.add(const Duration(days: 1));
    }
    return time;
  }

  Duration getTimeUntilNextPrayer([DateTime? now]) {
    final effectiveNow = now ?? DateTime.now();
    return getNextPrayerTime(effectiveNow).difference(effectiveNow);
  }

  DateTime? getPreviousPrayerTime([DateTime? now]) {
    final effectiveNow = now ?? DateTime.now();
    if (effectiveNow.isBefore(fajr)) {
      return isha.subtract(const Duration(days: 1));
    }
    if (effectiveNow.isBefore(sunrise)) {
      return fajr;
    }
    if (effectiveNow.isBefore(dhuhr)) {
      return sunrise;
    }
    if (effectiveNow.isBefore(asr)) {
      return dhuhr;
    }
    if (effectiveNow.isBefore(maghrib)) {
      return asr;
    }
    if (effectiveNow.isBefore(isha)) {
      return maghrib;
    }
    return isha;
  }

  double getCircularProgress([DateTime? now]) {
    final effectiveNow = now ?? DateTime.now();

    // Sequence of all prayer/event times to define intervals
    final events = [fajr, sunrise, dhuhr, asr, maghrib, isha];

    // Handle the interval between Isha (yesterday) and Fajr (today)
    final yesterdayIsha = isha.subtract(const Duration(days: 1));
    if (effectiveNow.isAfter(yesterdayIsha) && effectiveNow.isBefore(fajr)) {
      final total = fajr.difference(yesterdayIsha).inSeconds;
      final elapsed = effectiveNow.difference(yesterdayIsha).inSeconds;
      return (elapsed / total).clamp(0.0, 1.0);
    }

    // Handle intervals between today's events
    for (int i = 0; i < events.length - 1; i++) {
      final start = events[i];
      final end = events[i + 1];

      if ((effectiveNow.isAfter(start) ||
              effectiveNow.isAtSameMomentAs(start)) &&
          effectiveNow.isBefore(end)) {
        final total = end.difference(start).inSeconds;
        final elapsed = effectiveNow.difference(start).inSeconds;
        return (elapsed / total).clamp(0.0, 1.0);
      }
    }

    // Handle the interval between Isha (today) and Fajr (tomorrow)
    final tomorrowFajr = fajr.add(const Duration(days: 1));
    if ((effectiveNow.isAfter(isha) || effectiveNow.isAtSameMomentAs(isha)) &&
        effectiveNow.isBefore(tomorrowFajr)) {
      final total = tomorrowFajr.difference(isha).inSeconds;
      final elapsed = effectiveNow.difference(isha).inSeconds;
      return (elapsed / total).clamp(0.0, 1.0);
    }

    return 0.0;
  }

  PrayerDisplayInfo getDisplayInfo([DateTime? now]) {
    final effectiveNow = now ?? DateTime.now();

    // ── الصلوات الحقيقية فقط (الشروق مستثنى) ──
    final realPrayers = [
      (PrayerName.fajr, fajr),
      (PrayerName.dhuhr, dhuhr),
      (PrayerName.asr, asr),
      (PrayerName.maghrib, maghrib),
      (PrayerName.isha, isha),
    ];

    // ── Step 1: هل نحن في نافذة الـ 30 دقيقة لصلاة ما؟ ──
    for (final entry in realPrayers) {
      final name = entry.$1;
      final time = entry.$2;
      final windowEnd = time.add(const Duration(minutes: 30));

      if ((effectiveNow.isAfter(time) || effectiveNow.isAtSameMomentAs(time)) &&
          effectiveNow.isBefore(windowEnd)) {
        return PrayerDisplayInfo(
          prayer: name,
          isCountingUp: true, // عداد تصاعدي (مضى)
          isSunriseWindow: false,
          duration: effectiveNow.difference(time),
          targetTime: time,
          label: AppStrings.homeCurrentLabel,
          progress: getCircularProgress(effectiveNow),
        );
      }
    }

    // ── Step 2: هل نحن بين نهاية نافذة الفجر وأذان الظهر؟ (وقت الشروق) ──
    final fajrWindowEnd = fajr.add(const Duration(minutes: 30));
    if ((effectiveNow.isAfter(fajrWindowEnd) ||
            effectiveNow.isAtSameMomentAs(fajrWindowEnd)) &&
        effectiveNow.isBefore(dhuhr)) {
      return PrayerDisplayInfo(
        prayer: PrayerName.dhuhr, // العداد للظهر
        isCountingUp: false, // عداد تنازلي (متبقي)
        isSunriseWindow: true, // خلفية الشروق
        duration: dhuhr.difference(effectiveNow),
        targetTime: dhuhr,
        label: AppStrings.homeSunriseWindow,
        progress: getCircularProgress(effectiveNow),
      );
    }

    // ── Step 3: قبل الفجر أو بين الصلوات الأخرى ──
    PrayerName nextPrayer;
    DateTime nextTime;

    if (effectiveNow.isBefore(fajr)) {
      nextPrayer = PrayerName.fajr;
      nextTime = fajr;
    } else if (effectiveNow.isBefore(dhuhr)) {
      nextPrayer = PrayerName.dhuhr;
      nextTime = dhuhr;
    } else if (effectiveNow.isBefore(asr)) {
      nextPrayer = PrayerName.asr;
      nextTime = asr;
    } else if (effectiveNow.isBefore(maghrib)) {
      nextPrayer = PrayerName.maghrib;
      nextTime = maghrib;
    } else if (effectiveNow.isBefore(isha)) {
      nextPrayer = PrayerName.isha;
      nextTime = isha;
    } else {
      // بعد نافذة العشاء - فجر الغد
      nextPrayer = PrayerName.fajr;
      nextTime = fajr.add(const Duration(days: 1));
    }

    return PrayerDisplayInfo(
      prayer: nextPrayer,
      isCountingUp: false, // عداد تنازلي (متبقي)
      isSunriseWindow: false,
      duration: nextTime.difference(effectiveNow),
      targetTime: nextTime,
      label: AppStrings.homeNextLabel,
      progress: getCircularProgress(effectiveNow),
    );
  }

  @override
  List<Object?> get props => [
    fajr,
    sunrise,
    dhuhr,
    asr,
    maghrib,
    isha,
    date,
    hijriDate,
    hijriDateEn,
    latitude,
    longitude,
    cityName,
    calculationMethod,
  ];
}
