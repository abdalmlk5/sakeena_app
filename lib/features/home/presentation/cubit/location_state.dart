import 'package:equatable/equatable.dart';

abstract class LocationState extends Equatable {
  const LocationState();

  @override
  List<Object?> get props => [];
}

class LocationInitial extends LocationState {}

class LocationLoading extends LocationState {}

class LocationLoaded extends LocationState {
  final double latitude;
  final double longitude;
  final String cityName;

  const LocationLoaded({
    required this.latitude,
    required this.longitude,
    required this.cityName,
  });

  @override
  List<Object?> get props => [latitude, longitude, cityName];
}

class LocationError extends LocationState {
  final String message;
  final bool isPermissionDenied;

  const LocationError({required this.message, this.isPermissionDenied = false});

  @override
  List<Object?> get props => [message, isPermissionDenied];
}
