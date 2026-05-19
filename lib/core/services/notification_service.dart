import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:injectable/injectable.dart';
import 'package:timezone/timezone.dart' as tz;

import '../../features/home/domain/entities/prayer_notif_settings_entity.dart';
import '../../features/home/domain/entities/prayer_times_entity.dart';

@singleton
class NotificationService {
  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  Future<void> initialize() async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const ios = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );
    await _plugin.initialize(
      const InitializationSettings(android: android, iOS: ios),
    );
    await _createChannel();
  }

  Future<void> _createChannel() async {
    const ch = AndroidNotificationChannel(
      'sakeena_prayer',
      'مواقيت الصلاة — Sakeena',
      description: 'إشعارات أوقات الصلاة',
      importance: Importance.high,
      playSound: true,
      enableVibration: true,
    );
    await _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(ch);
  }

  Future<void> scheduleAll({
    required List<PrayerTimesEntity> month,
    required Map<PrayerName, PrayerNotifSettingsEntity> settings,
  }) async {
    await _plugin.cancelAll();
    final prayers = [
      PrayerName.fajr,
      PrayerName.dhuhr,
      PrayerName.asr,
      PrayerName.maghrib,
      PrayerName.isha,
    ];

    for (var day in month) {
      for (var prayer in prayers) {
        final s =
            settings[prayer] ?? PrayerNotifSettingsEntity.defaultFor(prayer);
        final t = day.getPrayerTime(prayer);

        if (s.adhanEnabled) {
          await _schedule(
            _id(day.date, prayer, 0),
            _arName(prayer),
            'حان وقت ${_arName(prayer)}',
            t,
          );
        }
        if (s.preAdhanEnabled) {
          await _schedule(
            _id(day.date, prayer, 1),
            'تنبيه: ${_arName(prayer)}',
            '${_arName(prayer)} بعد ${s.preAdhanMinutes} دقيقة',
            t.subtract(Duration(minutes: s.preAdhanMinutes)),
          );
        }
        if (s.iqamaEnabled) {
          await _schedule(
            _id(day.date, prayer, 2),
            'إقامة ${_arName(prayer)}',
            'حان وقت الإقامة',
            t.add(Duration(minutes: s.iqamaMinutes)),
          );
        }
      }
    }
  }

  Future<void> _schedule(
    int id,
    String title,
    String body,
    DateTime time,
  ) async {
    if (time.isBefore(DateTime.now())) return;
    await _plugin.zonedSchedule(
      id,
      title,
      body,
      tz.TZDateTime.from(time, tz.local),
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'sakeena_prayer',
          'مواقيت الصلاة — Sakeena',
          importance: Importance.high,
          priority: Priority.high,
        ),
      ),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
    );
  }

  int _id(DateTime d, PrayerName p, int t) =>
      d.month * 10000 + d.day * 100 + p.index * 10 + t;

  String _arName(PrayerName p) {
    const m = {
      PrayerName.fajr: 'الفجر',
      PrayerName.dhuhr: 'الظهر',
      PrayerName.asr: 'العصر',
      PrayerName.maghrib: 'المغرب',
      PrayerName.isha: 'العشاء',
    };
    return m[p]!;
  }
}
