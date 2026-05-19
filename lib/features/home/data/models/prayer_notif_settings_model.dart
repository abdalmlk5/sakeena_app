import '../../domain/entities/prayer_notif_settings_entity.dart';
import '../../domain/entities/prayer_times_entity.dart';

class PrayerNotifSettingsModel extends PrayerNotifSettingsEntity {
  const PrayerNotifSettingsModel({
    required super.prayer,
    required super.adhanEnabled,
    required super.preAdhanEnabled,
    required super.preAdhanMinutes,
    required super.iqamaEnabled,
    required super.iqamaMinutes,
  });

  factory PrayerNotifSettingsModel.fromEntity(PrayerNotifSettingsEntity e) {
    return PrayerNotifSettingsModel(
      prayer: e.prayer,
      adhanEnabled: e.adhanEnabled,
      preAdhanEnabled: e.preAdhanEnabled,
      preAdhanMinutes: e.preAdhanMinutes,
      iqamaEnabled: e.iqamaEnabled,
      iqamaMinutes: e.iqamaMinutes,
    );
  }

  factory PrayerNotifSettingsModel.defaultSettings(PrayerName prayer) {
    return PrayerNotifSettingsModel(
      prayer: prayer,
      adhanEnabled: true,
      preAdhanEnabled: false,
      preAdhanMinutes: 10,
      iqamaEnabled: false,
      iqamaMinutes: 15,
    );
  }

  factory PrayerNotifSettingsModel.fromJson(Map<String, dynamic> json) =>
      PrayerNotifSettingsModel(
        prayer: PrayerName.values.firstWhere(
          (p) => p.name == json['prayerName'],
        ),
        adhanEnabled: json['adhanEnabled'] ?? true,
        preAdhanEnabled: json['preAdhanEnabled'] ?? false,
        preAdhanMinutes: json['preAdhanMinutes'] ?? 10,
        iqamaEnabled: json['iqamaEnabled'] ?? false,
        iqamaMinutes: json['iqamaMinutes'] ?? 15,
      );

  Map<String, dynamic> toJson() => {
    'prayerName': prayer.name,
    'adhanEnabled': adhanEnabled,
    'preAdhanEnabled': preAdhanEnabled,
    'preAdhanMinutes': preAdhanMinutes,
    'iqamaEnabled': iqamaEnabled,
    'iqamaMinutes': iqamaMinutes,
  };

  @override
  PrayerNotifSettingsModel copyWith({
    PrayerName? prayer,
    bool? adhanEnabled,
    bool? preAdhanEnabled,
    int? preAdhanMinutes,
    bool? iqamaEnabled,
    int? iqamaMinutes,
  }) {
    return PrayerNotifSettingsModel(
      prayer: prayer ?? this.prayer,
      adhanEnabled: adhanEnabled ?? this.adhanEnabled,
      preAdhanEnabled: preAdhanEnabled ?? this.preAdhanEnabled,
      preAdhanMinutes: preAdhanMinutes ?? this.preAdhanMinutes,
      iqamaEnabled: iqamaEnabled ?? this.iqamaEnabled,
      iqamaMinutes: iqamaMinutes ?? this.iqamaMinutes,
    );
  }
}
