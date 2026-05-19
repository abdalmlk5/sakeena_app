import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../domain/entities/prayer_notif_settings_entity.dart';
import '../../domain/entities/prayer_times_entity.dart';
import '../../domain/repositories/prayer_times_repository.dart';
import '../datasources/prayer_times_local_datasource.dart';
import '../datasources/prayer_times_remote_datasource.dart';
import '../models/prayer_notif_settings_model.dart';
import '../models/prayer_times_model.dart';

@Injectable(as: PrayerTimesRepository)
class PrayerTimesRepositoryImpl implements PrayerTimesRepository {
  final PrayerTimesLocalDataSource localDataSource;
  final PrayerTimesRemoteDataSource remoteDataSource;

  PrayerTimesRepositoryImpl(this.localDataSource, this.remoteDataSource);

  @override
  Future<Either<Failure, List<PrayerTimesEntity>>> getPrayerTimesForMonth({
    required double latitude,
    required double longitude,
    required int calculationMethod,
    required int year,
    required int month,
  }) async {
    try {
      if (await localDataSource.isCacheValid(
        latitude,
        longitude,
        calculationMethod,
        year,
        month,
      )) {
        final cachedModels = await localDataSource.getCachedPrayerTimes();
        if (cachedModels != null) {
          // فلترة البيانات للشهر والسنة المطلوبين فقط
          final filtered = cachedModels
              .where((m) => m.date.year == year && m.date.month == month)
              .toList();

          if (filtered.isNotEmpty) {
            return Right(filtered);
          }
        }
      }

      try {
        final remoteModels = await remoteDataSource.getMonthFromApi(
          latitude: latitude,
          longitude: longitude,
          method: calculationMethod,
          year: year,
          month: month,
        );
        await localDataSource.cachePrayerTimes(remoteModels, year, month);
        return Right(remoteModels);
      } catch (e) {
        return Left(ServerFailure(e.toString()));
      }
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, PrayerTimesEntity?>> getCachedToday() async {
    try {
      final models = await localDataSource.getCachedPrayerTimes();
      if (models == null) return const Right(null);

      final now = DateTime.now();
      try {
        final today = models.firstWhere(
          (m) =>
              m.date.day == now.day &&
              m.date.month == now.month &&
              m.date.year == now.year,
        );
        return Right(today);
      } catch (_) {
        return const Right(null);
      }
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> cacheMonth(
    List<PrayerTimesEntity> times,
  ) async {
    try {
      final models = times.map((e) => PrayerTimesModel.fromEntity(e)).toList();
      final first = models.first;
      await localDataSource.cachePrayerTimes(
        models,
        first.date.year,
        first.date.month,
      );
      return const Right(unit);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, bool>> isCacheValid({
    required double latitude,
    required double longitude,
    required int calculationMethod,
    required int year,
    required int month,
  }) async {
    try {
      final isValid = await localDataSource.isCacheValid(
        latitude,
        longitude,
        calculationMethod,
        year,
        month,
      );
      return Right(isValid);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, PrayerNotifSettingsEntity>> getNotifSettings(
    PrayerName prayer,
  ) async {
    try {
      final model = await localDataSource.getNotifSettings(prayer.name);
      return Right(model);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Unit>> saveNotifSettings(
    PrayerNotifSettingsEntity settings,
  ) async {
    try {
      await localDataSource.saveNotifSettings(
        PrayerNotifSettingsModel.fromEntity(settings),
      );
      return const Right(unit);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }
}
