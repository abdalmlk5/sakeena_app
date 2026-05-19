import 'package:dartz/dartz.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';

@injectable
class GetLocationUseCase {
  Future<Either<Failure, LocationResult>> call() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Left(ServerFailure('Location services are disabled.'));
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Left(PermissionFailure('Location permissions are denied'));
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Left(
        PermissionFailure(
          'Location permissions are permanently denied, we cannot request permissions.',
        ),
      );
    }

    try {
      Position? position;
      try {
        position = await Geolocator.getCurrentPosition(
          locationSettings: const LocationSettings(
            accuracy: LocationAccuracy.medium,
            timeLimit: Duration(seconds: 15),
          ),
        );
      } catch (e) {
        position = await Geolocator.getLastKnownPosition();
      }

      if (position == null) {
        return Left(
          ServerFailure(
            'Could not determine location. Please ensure GPS is enabled.',
          ),
        );
      }

      String cityName = 'Unknown';
      try {
        List<Placemark> placemarks = await placemarkFromCoordinates(
          position.latitude,
          position.longitude,
        );
        if (placemarks.isNotEmpty) {
          Placemark place = placemarks[0];

          String extractCityName(Placemark place) {
            final candidates = [
              place.locality,
              place.subAdministrativeArea,
              place.administrativeArea,
              place.country,
            ].where((c) => c != null && c.trim().length >= 3).toList();

            return candidates.isNotEmpty ? candidates.first! : 'Unknown';
          }

          cityName = extractCityName(place);
        }
      } catch (_) {}

      return Right(
        LocationResult(
          latitude: position.latitude,
          longitude: position.longitude,
          cityName: cityName,
        ),
      );
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}

class LocationResult {
  final double latitude;
  final double longitude;
  final String cityName;

  LocationResult({
    required this.latitude,
    required this.longitude,
    required this.cityName,
  });
}
