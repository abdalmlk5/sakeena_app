import '../../domain/entities/prayer_times_entity.dart';

class PrayerTimesModel extends PrayerTimesEntity {
  const PrayerTimesModel({
    required super.fajr,
    required super.sunrise,
    required super.dhuhr,
    required super.asr,
    required super.maghrib,
    required super.isha,
    required super.date,
    required super.hijriDate,
    required super.hijriDateEn,
    required super.latitude,
    required super.longitude,
    required super.cityName,
    required super.calculationMethod,
  });

  factory PrayerTimesModel.fromEntity(PrayerTimesEntity entity) {
    return PrayerTimesModel(
      fajr: entity.fajr,
      sunrise: entity.sunrise,
      dhuhr: entity.dhuhr,
      asr: entity.asr,
      maghrib: entity.maghrib,
      isha: entity.isha,
      date: entity.date,
      hijriDate: entity.hijriDate,
      hijriDateEn: entity.hijriDateEn,
      latitude: entity.latitude,
      longitude: entity.longitude,
      cityName: entity.cityName,
      calculationMethod: entity.calculationMethod,
    );
  }

  factory PrayerTimesModel.fromJson(Map<String, dynamic> json) =>
      PrayerTimesModel(
        fajr: DateTime.parse(json['fajr']),
        sunrise: DateTime.parse(json['sunrise']),
        dhuhr: DateTime.parse(json['dhuhr']),
        asr: DateTime.parse(json['asr']),
        maghrib: DateTime.parse(json['maghrib']),
        isha: DateTime.parse(json['isha']),
        date: DateTime.parse(json['date']),
        hijriDate: json['hijriDate'],
        hijriDateEn: json['hijriDateEn'],
        latitude: json['latitude'].toDouble(),
        longitude: json['longitude'].toDouble(),
        cityName: json['cityName'],
        calculationMethod: json['calculationMethod'],
      );

  Map<String, dynamic> toJson() => {
    'fajr': fajr.toIso8601String(),
    'sunrise': sunrise.toIso8601String(),
    'dhuhr': dhuhr.toIso8601String(),
    'asr': asr.toIso8601String(),
    'maghrib': maghrib.toIso8601String(),
    'isha': isha.toIso8601String(),
    'date': date.toIso8601String(),
    'hijriDate': hijriDate,
    'hijriDateEn': hijriDateEn,
    'latitude': latitude,
    'longitude': longitude,
    'cityName': cityName,
    'calculationMethod': calculationMethod,
  };

  PrayerTimesEntity toEntity() => this;
}
