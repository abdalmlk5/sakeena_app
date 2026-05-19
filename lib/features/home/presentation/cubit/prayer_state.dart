import 'package:equatable/equatable.dart';

import '../../domain/entities/prayer_notif_settings_entity.dart';
import '../../domain/entities/prayer_times_entity.dart';

abstract class PrayerState extends Equatable {
  const PrayerState();

  @override
  List<Object?> get props => [];
}

class PrayerInitial extends PrayerState {}

class PrayerLoading extends PrayerState {}

class PrayerManualLocationRequired extends PrayerState {}

class PrayerCacheExpiredNoInternet extends PrayerState {
  final PrayerTimesEntity? lastKnownToday;

  const PrayerCacheExpiredNoInternet({this.lastKnownToday});

  @override
  List<Object?> get props => [lastKnownToday];
}

class PrayerLoaded extends PrayerState {
  final PrayerTimesEntity today;
  final List<PrayerTimesEntity> month;
  final String cityName;
  final Map<PrayerName, PrayerNotifSettingsEntity> notifSettings;
  final DateTime lastUpdate;

  const PrayerLoaded({
    required this.today,
    required this.month,
    required this.cityName,
    required this.notifSettings,
    required this.lastUpdate,
  });

  @override
  List<Object?> get props => [
    today,
    month,
    cityName,
    notifSettings,
    lastUpdate,
  ];
}

class PrayerPrefetchingBackground extends PrayerLoaded {
  const PrayerPrefetchingBackground({
    required super.today,
    required super.month,
    required super.cityName,
    required super.notifSettings,
    required super.lastUpdate,
  });
}

class PrayerError extends PrayerState {
  final String message;
  final bool isLocationError;

  const PrayerError(this.message, [this.isLocationError = false]);

  @override
  List<Object?> get props => [message, isLocationError];
}

class PrayerLocationChangedDetected extends PrayerState {
  final double currentLat;
  final double currentLng;
  final String currentCityName;
  final String savedCityName;
  final PrayerTimesEntity currentPrayerTimes;

  const PrayerLocationChangedDetected({
    required this.currentLat,
    required this.currentLng,
    required this.currentCityName,
    required this.savedCityName,
    required this.currentPrayerTimes,
  });

  @override
  List<Object?> get props => [
    currentLat,
    currentLng,
    currentCityName,
    savedCityName,
    currentPrayerTimes,
  ];
}
