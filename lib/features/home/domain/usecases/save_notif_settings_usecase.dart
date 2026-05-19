import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/services/notification_service.dart';
import '../entities/prayer_notif_settings_entity.dart';
import '../entities/prayer_times_entity.dart';
import '../repositories/prayer_times_repository.dart';

@injectable
class SaveNotifSettingsUseCase {
  final PrayerTimesRepository repository;
  final NotificationService notificationService;

  SaveNotifSettingsUseCase(this.repository, this.notificationService);

  Future<Either<Failure, Unit>> call(SaveNotifSettingsParams params) async {
    final result = await repository.saveNotifSettings(params.settings);
    return result.fold((failure) => Left(failure), (unit) => Right(unit));
  }
}

class SaveNotifSettingsParams extends Equatable {
  final PrayerNotifSettingsEntity settings;
  final List<PrayerTimesEntity> monthTimes;

  const SaveNotifSettingsParams({
    required this.settings,
    required this.monthTimes,
  });

  @override
  List<Object?> get props => [settings, monthTimes];
}
