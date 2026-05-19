import 'dart:convert';

import 'package:collection/collection.dart';
import 'package:injectable/injectable.dart';
import 'package:sakeena_app/core/utils/app_keys.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/home/data/models/prayer_times_model.dart';

@singleton
class PrayerCacheService {
  final SharedPreferences _prefs;

  static const int prefetchDaysBeforeEnd = 5;

  PrayerCacheService(this._prefs);

  bool isCacheValid({
    required double lat,
    required double lng,
    required int method,
  }) {
    if (!_prefs.containsKey(AppKeys.prayerCacheDataKey)) return false;
    final meta = _getMetadata();
    if (meta == null) return false;

    // 1. تحقق من الموقع (0.1 درجة = ~11 كيلومتر)
    if ((meta.latitude - lat).abs() > 0.1) return false;
    if ((meta.longitude - lng).abs() > 0.1) return false;

    // 2. تحقق من طريقة الحساب
    if (meta.calculationMethod != method) return false;

    // 3. تحقق من وجود بيانات اليوم تحديداً في الكاش
    return getTodayFromCache() != null;
  }

  PrayerTimesModel? getTodayFromCache() {
    final now = DateTime.now();
    try {
      final all = _getAllFromPrefs();
      return all.firstWhereOrNull(
        (m) =>
            m.date.day == now.day &&
            m.date.month == now.month &&
            m.date.year == now.year,
      );
    } catch (_) {
      return null;
    }
  }

  List<PrayerTimesModel> getMonthFromCache() {
    return _getAllFromPrefs();
  }

  Future<void> saveMonth({
    required List<PrayerTimesModel> times,
    required double lat,
    required double lng,
    required int method,
    required int year,
    required int month,
  }) async {
    await _saveAllToPrefs(times);

    await _saveMetadata(
      CacheMetadata(
        year: year,
        month: month,
        latitude: lat,
        longitude: lng,
        calculationMethod: method,
        savedAt: DateTime.now(),
      ),
    );
  }

  Future<void> appendTimes(List<PrayerTimesModel> times) async {
    await clearExpiredData();

    final all = _getAllFromPrefs();
    for (final t in times) {
      all.removeWhere(
        (m) =>
            m.date.day == t.date.day &&
            m.date.month == t.date.month &&
            m.date.year == t.date.year,
      );
    }
    all.addAll(times);
    await _saveAllToPrefs(all);
  }

  bool shouldPrefetchNextMonth() {
    final now = DateTime.now();
    final lastDayOfMonth = DateTime(now.year, now.month + 1, 0).day;
    return now.day >= (lastDayOfMonth - prefetchDaysBeforeEnd);
  }

  bool isNextMonthCached() {
    final now = DateTime.now();
    final nextMonth = DateTime(now.year, now.month + 1, 1);
    final all = _getAllFromPrefs();
    return all.any(
      (m) => m.date.month == nextMonth.month && m.date.year == nextMonth.year,
    );
  }

  Future<void> clearExpiredData() async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    final all = _getAllFromPrefs();
    final fresh = all.where((model) {
      return !model.date.isBefore(today);
    }).toList();

    if (fresh.length != all.length) {
      await _saveAllToPrefs(fresh);
    }
  }

  List<PrayerTimesModel> _getAllFromPrefs() {
    final jsonString = _prefs.getString(AppKeys.prayerCacheDataKey);
    if (jsonString == null) return [];
    try {
      final List<dynamic> decoded = jsonDecode(jsonString);
      return decoded.map((e) => PrayerTimesModel.fromJson(e)).toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> _saveAllToPrefs(List<PrayerTimesModel> list) async {
    final jsonString = jsonEncode(list.map((e) => e.toJson()).toList());
    await _prefs.setString(AppKeys.prayerCacheDataKey, jsonString);
  }

  CacheMetadata? _getMetadata() {
    final jsonString = _prefs.getString(AppKeys.prayerCacheMetaKey);
    if (jsonString == null) return null;
    try {
      return CacheMetadata.fromJson(jsonDecode(jsonString));
    } catch (_) {
      return null;
    }
  }

  Future<void> _saveMetadata(CacheMetadata meta) async {
    await _prefs.setString(
      AppKeys.prayerCacheMetaKey,
      jsonEncode(meta.toJson()),
    );
  }
}

class CacheMetadata {
  final int year, month, calculationMethod;
  final double latitude, longitude;
  final DateTime savedAt;

  CacheMetadata({
    required this.year,
    required this.month,
    required this.calculationMethod,
    required this.latitude,
    required this.longitude,
    required this.savedAt,
  });

  factory CacheMetadata.fromJson(Map<String, dynamic> json) {
    return CacheMetadata(
      year: json['year'],
      month: json['month'],
      calculationMethod: json['calculationMethod'],
      latitude: json['latitude'],
      longitude: json['longitude'],
      savedAt: DateTime.parse(json['savedAt']),
    );
  }

  Map<String, dynamic> toJson() => {
    'year': year,
    'month': month,
    'calculationMethod': calculationMethod,
    'latitude': latitude,
    'longitude': longitude,
    'savedAt': savedAt.toIso8601String(),
  };
}
