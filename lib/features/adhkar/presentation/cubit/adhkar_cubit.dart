import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/dhikr.dart';
import 'adhkar_state.dart';

class AdhkarCubit extends Cubit<AdhkarState> {
  AdhkarCubit() : super(AdhkarInitial());

  Future<void> loadAdhkar(String categoryId) async {
    emit(AdhkarLoading());
    try {
      final String response = await rootBundle.loadString(
        'assets/data/adhkar/$categoryId.json',
      );
      final List<dynamic> data = json.decode(response);
      final List<Dhikr> adhkar = data
          .map((json) => Dhikr.fromJson(json))
          .toList();
      emit(AdhkarLoaded(adhkar));
    } catch (e) {
      emit(AdhkarError(e.toString()));
    }
  }
}
