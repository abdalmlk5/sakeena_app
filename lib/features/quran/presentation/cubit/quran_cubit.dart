import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/surah.dart';
import 'quran_state.dart';

class QuranCubit extends Cubit<QuranState> {
  QuranCubit() : super(QuranInitial());

  Future<void> loadSurahs() async {
    emit(QuranLoading());
    try {
      final String response = await rootBundle.loadString(
        'assets/data/quran/surahs.json',
      );
      final List<dynamic> data = json.decode(response);
      final List<Surah> surahs = data
          .map((json) => Surah.fromJson(json))
          .toList();
      emit(QuranLoaded(surahs));
    } catch (e) {
      emit(QuranError(e.toString()));
    }
  }

  Future<void> loadSurahDetail(int surahNumber) async {
    final currentState = state;
    if (currentState is QuranLoaded) {
      emit(QuranLoading());
      try {
        final String response = await rootBundle.loadString(
          'assets/data/quran/surah_$surahNumber.json',
        );
        final List<dynamic> data = json.decode(response);
        final List<Ayah> ayahs = data
            .map((json) => Ayah.fromJson(json))
            .toList();
        emit(currentState.copyWith(ayahs: ayahs));
      } catch (e) {
        emit(QuranError(e.toString()));
      }
    }
  }
}
