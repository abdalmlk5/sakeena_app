import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../entities/prayer_times_entity.dart';
import '../repositories/prayer_times_repository.dart';

@injectable
class GetPrayerTimesUseCase {
  final PrayerTimesRepository repository;

  GetPrayerTimesUseCase(this.repository);

  Future<Either<Failure, List<PrayerTimesEntity>>> call(
    GetPrayerTimesParams params,
  ) async {
    return await repository.getPrayerTimesForMonth(
      latitude: params.latitude,
      longitude: params.longitude,
      calculationMethod: params.calculationMethod,
      year: params.year,
      month: params.month,
    );
  }
}

class GetPrayerTimesParams extends Equatable {
  final double latitude;
  final double longitude;
  final int calculationMethod;
  final int year;
  final int month;

  const GetPrayerTimesParams({
    required this.latitude,
    required this.longitude,
    required this.calculationMethod,
    required this.year,
    required this.month,
  });

  @override
  List<Object?> get props => [
    latitude,
    longitude,
    calculationMethod,
    year,
    month,
  ];
}
