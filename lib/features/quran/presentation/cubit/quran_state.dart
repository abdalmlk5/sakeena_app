import 'package:equatable/equatable.dart';

import '../../domain/entities/surah.dart';

abstract class QuranState extends Equatable {
  const QuranState();

  @override
  List<Object?> get props => [];
}

class QuranInitial extends QuranState {}

class QuranLoading extends QuranState {}

class QuranLoaded extends QuranState {
  final List<Surah> surahs;
  final List<Ayah>? ayahs;
  const QuranLoaded(this.surahs, {this.ayahs});

  @override
  List<Object?> get props => [surahs, ayahs];

  QuranLoaded copyWith({List<Surah>? surahs, List<Ayah>? ayahs}) {
    return QuranLoaded(surahs ?? this.surahs, ayahs: ayahs ?? this.ayahs);
  }
}

class QuranError extends QuranState {
  final String message;
  const QuranError(this.message);

  @override
  List<Object?> get props => [message];
}
