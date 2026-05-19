import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../models/prayer_times_model.dart';

abstract interface class PrayerTimesRemoteDataSource {
  Future<List<PrayerTimesModel>> getMonthFromApi({
    required double latitude,
    required double longitude,
    required int method,
    required int year,
    required int month,
  });
}

@Injectable(as: PrayerTimesRemoteDataSource)
class PrayerTimesRemoteDataSourceImpl implements PrayerTimesRemoteDataSource {
  final Dio _dio;

  PrayerTimesRemoteDataSourceImpl(this._dio);

  @override
  Future<List<PrayerTimesModel>> getMonthFromApi({
    required double latitude,
    required double longitude,
    required int method,
    required int year,
    required int month,
  }) async {
    try {
      final response = await _dio.get(
        'https://api.aladhan.com/v1/calendar/$year/$month',
        queryParameters: {
          'latitude': latitude,
          'longitude': longitude,
          'method': _mapMethod(method),
          'school': 0,
        },
      );

      if (response.statusCode == 200) {
        final List data = response.data['data'];
        return data.map((dayData) {
          final timings = dayData['timings'];
          final gDate = dayData['date']['gregorian'];
          final hDate = dayData['date']['hijri'];

          final d = int.parse(gDate['day']);
          final m = gDate['month']['number'];
          final y = gDate['year'];

          return PrayerTimesModel(
            fajr: _parseTime(timings['Fajr'], y, m, d),
            sunrise: _parseTime(timings['Sunrise'], y, m, d),
            dhuhr: _parseTime(timings['Dhuhr'], y, m, d),
            asr: _parseTime(timings['Asr'], y, m, d),
            maghrib: _parseTime(timings['Maghrib'], y, m, d),
            isha: _parseTime(timings['Isha'], y, m, d),
            date: DateTime(int.parse(y), m, d),
            hijriDate:
                '${hDate['day']} ${hDate['month']['ar']} ${hDate['year']}',
            hijriDateEn:
                '${hDate['day']} ${hDate['month']['en']} ${hDate['year']}',
            latitude: latitude,
            longitude: longitude,
            cityName: '',
            calculationMethod: method,
          );
        }).toList();
      } else {
        throw ServerFailure('Failed to load prayer times from API');
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw TimeoutFailure('Connection Timeout');
      }
      throw ServerFailure(e.message ?? 'Unknown API error');
    } catch (e) {
      throw ServerFailure(e.toString());
    }
  }

  DateTime _parseTime(String s, String year, int month, int day) {
    final clean = s.split(' ')[0];
    final parts = clean.split(':');
    return DateTime(
      int.parse(year),
      month,
      day,
      int.parse(parts[0]),
      int.parse(parts[1]),
    );
  }

  int _mapMethod(int localMethod) {
    // 0→0, 1→3, 2→1, 3→2, 4→4, 5→8, 6→9, 7→10, 8→11, 9→15, 10→13
    const map = {
      0: 0,
      1: 3,
      2: 1,
      3: 2,
      4: 4,
      5: 8,
      6: 9,
      7: 10,
      8: 11,
      9: 15,
      10: 13,
    };
    return map[localMethod] ?? 0;
  }
}
