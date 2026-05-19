import 'package:equatable/equatable.dart';
import '../../domain/entities/dhikr.dart';

abstract class AdhkarState extends Equatable {
  const AdhkarState();

  @override
  List<Object?> get props => [];
}

class AdhkarInitial extends AdhkarState {}

class AdhkarLoading extends AdhkarState {}

class AdhkarLoaded extends AdhkarState {
  final List<Dhikr> adhkar;
  const AdhkarLoaded(this.adhkar);

  @override
  List<Object?> get props => [adhkar];
}

class AdhkarError extends AdhkarState {
  final String message;
  const AdhkarError(this.message);

  @override
  List<Object?> get props => [message];
}
