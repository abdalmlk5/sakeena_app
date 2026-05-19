import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../entities/prayer_notif_settings_entity.dart';
import '../entities/prayer_times_entity.dart';

abstract interface class PrayerTimesRepository {
  Future<Either<Failure, List<PrayerTimesEntity>>> getPrayerTimesForMonth({
    required double latitude,
    required double longitude,
    required int calculationMethod,
    required int year,
    required int month,
  });

  Future<Either<Failure, PrayerTimesEntity?>> getCachedToday();

  Future<Either<Failure, Unit>> cacheMonth(List<PrayerTimesEntity> times);

  Future<Either<Failure, bool>> isCacheValid({
    required double latitude,
    required double longitude,
    required int calculationMethod,
    required int year,
    required int month,
  });

  Future<Either<Failure, PrayerNotifSettingsEntity>> getNotifSettings(
    PrayerName prayer,
  );

  Future<Either<Failure, Unit>> saveNotifSettings(
    PrayerNotifSettingsEntity settings,
  );
}
