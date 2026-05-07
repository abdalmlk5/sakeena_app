import 'dart:math';

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';
import 'package:sakeena_app/core/theme/theme_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'onboarding_state.dart';

@injectable
class OnboardingCubit extends Cubit<OnboardingState> {
  final SharedPreferences _prefs;

  OnboardingCubit(this._prefs) : super(OnboardingState.initial());

  void nextPage() =>
      emit(state.copyWith(currentPage: min(state.currentPage + 1, 3)));

  void previousPage() =>
      emit(state.copyWith(currentPage: max(state.currentPage - 1, 0)));

  void setPage(int page) => emit(state.copyWith(currentPage: page));

  void setLocationChoice(int choice) =>
      emit(state.copyWith(locationChoice: choice));

  void toggleNotifAdhan() =>
      emit(state.copyWith(notifAdhan: !state.notifAdhan));

  void toggleNotifPreAdhan() =>
      emit(state.copyWith(notifPreAdhan: !state.notifPreAdhan));

  void toggleNotifIqama() =>
      emit(state.copyWith(notifIqama: !state.notifIqama));

  void setTheme(ThemeMode mode) => emit(state.copyWith(selectedTheme: mode));

  Future<void> completeOnboarding(BuildContext context) async {
    await _savePreferences();
    _applyTheme();
    if (context.mounted) {
      context.go('/home');
    }
  }

  Future<void> skip(BuildContext context) async {
    // Optionally set default values before saving
    await _savePreferences();
    _applyTheme();
    if (context.mounted) {
      context.go('/home');
    }
  }

  Future<void> _savePreferences() async {
    await _prefs.setBool('onboarding_done', true);
    await _prefs.setInt('location_choice', state.locationChoice);
    await _prefs.setBool('notif_adhan', state.notifAdhan);
    await _prefs.setBool('notif_pre_adhan', state.notifPreAdhan);
    await _prefs.setBool('notif_iqama', state.notifIqama);
  }

  void _applyTheme() {
    switch (state.selectedTheme) {
      case ThemeMode.dark:
        ThemeCubit.I.setDark();
        break;
      case ThemeMode.light:
        ThemeCubit.I.setLight();
        break;
      case ThemeMode.system:
        ThemeCubit.I.setSystem();
        break;
    }
  }
}
