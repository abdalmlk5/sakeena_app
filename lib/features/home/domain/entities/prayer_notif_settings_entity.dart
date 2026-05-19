import 'package:equatable/equatable.dart';

import 'prayer_times_entity.dart';

class PrayerNotifSettingsEntity extends Equatable {
  final PrayerName prayer;
  final bool adhanEnabled;
  final bool preAdhanEnabled;
  final int preAdhanMinutes;
  final bool iqamaEnabled;
  final int iqamaMinutes;

  const PrayerNotifSettingsEntity({
    required this.prayer,
    this.adhanEnabled = true,
    this.preAdhanEnabled = false,
    this.preAdhanMinutes = 10,
    this.iqamaEnabled = false,
    this.iqamaMinutes = 15,
  });

  PrayerNotifSettingsEntity copyWith({
    PrayerName? prayer,
    bool? adhanEnabled,
    bool? preAdhanEnabled,
    int? preAdhanMinutes,
    bool? iqamaEnabled,
    int? iqamaMinutes,
  }) {
    return PrayerNotifSettingsEntity(
      prayer: prayer ?? this.prayer,
      adhanEnabled: adhanEnabled ?? this.adhanEnabled,
      preAdhanEnabled: preAdhanEnabled ?? this.preAdhanEnabled,
      preAdhanMinutes: preAdhanMinutes ?? this.preAdhanMinutes,
      iqamaEnabled: iqamaEnabled ?? this.iqamaEnabled,
      iqamaMinutes: iqamaMinutes ?? this.iqamaMinutes,
    );
  }

  factory PrayerNotifSettingsEntity.defaultFor(PrayerName prayer) {
    return PrayerNotifSettingsEntity(prayer: prayer);
  }

  @override
  List<Object?> get props => [
    prayer,
    adhanEnabled,
    preAdhanEnabled,
    preAdhanMinutes,
    iqamaEnabled,
    iqamaMinutes,
  ];
}
