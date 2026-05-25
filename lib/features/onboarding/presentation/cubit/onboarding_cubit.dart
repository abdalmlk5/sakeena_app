import 'dart:math';
import 'dart:ui' as ui;

import 'package:easy_localization/easy_localization.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';
import 'package:sakeena_app/core/theme/theme_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/utils/app_keys.dart';

part 'onboarding_state.dart';

@lazySingleton
class OnboardingCubit extends Cubit<OnboardingState> {
  final SharedPreferences _prefs;

  OnboardingCubit(this._prefs)
    : super(
        OnboardingState.initial(
          theme: ThemeCubit.I.state,
          locale: Locale(_prefs.getString(AppKeys.languageKey) ?? 'ar'),
        ),
      );

  void nextPage() =>
      emit(state.copyWith(currentPage: min(state.currentPage + 1, 3)));

  void previousPage() =>
      emit(state.copyWith(currentPage: max(state.currentPage - 1, 0)));

  void setPage(int page) => emit(state.copyWith(currentPage: page));

  void initLanguage(Locale locale) =>
      emit(state.copyWith(selectedLanguage: locale));

  void setLocationChoice(int choice) =>
      emit(state.copyWith(locationChoice: choice));

  void toggleNotifAdhan() =>
      emit(state.copyWith(notifAdhan: !state.notifAdhan));

  void toggleNotifPreAdhan() =>
      emit(state.copyWith(notifPreAdhan: !state.notifPreAdhan));

  void toggleNotifIqama() =>
      emit(state.copyWith(notifIqama: !state.notifIqama));

  void setTheme(ThemeMode mode) {
    emit(state.copyWith(selectedTheme: mode));
    _applyTheme();
  }

  void setLanguage(BuildContext context, Locale locale) {
    emit(state.copyWith(selectedLanguage: locale));
    context.setLocale(locale);
  }

  Future<void> completeOnboarding(BuildContext context) async {
    await _savePreferences();
    _applyTheme();
    if (context.mounted) {
      context.go('/home');
    }
  }

  Future<void> skip(BuildContext context) async {
    await _savePreferences();
    _applyTheme();
    if (context.mounted) {
      context.go('/home');
    }
  }

  Future<void> _savePreferences() async {
    await _prefs.setBool(AppKeys.onboardingKey, true);
    await _prefs.setInt(AppKeys.locationChoiceKey, state.locationChoice);
    await _prefs.setBool(AppKeys.notifAdhanKey, state.notifAdhan);
    await _prefs.setBool(AppKeys.notifPreAdhanKey, state.notifPreAdhan);
    await _prefs.setBool(AppKeys.notifIqamaKey, state.notifIqama);
    await _prefs.setString(
      AppKeys.languageKey,
      state.selectedLanguage.languageCode,
    );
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
