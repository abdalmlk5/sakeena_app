import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  static const _key = 'theme_mode';

  ThemeCubit._internal() : super(ThemeMode.dark);

  static final ThemeCubit instance = ThemeCubit._internal();

  static ThemeCubit get I => instance;

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_key);

    if (saved == 'light') {
      emit(ThemeMode.light);
    } else if (saved == 'system') {
      emit(ThemeMode.system);
    } else {
      emit(ThemeMode.dark);
    }
  }

  Future<void> _save(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, value);
  }

  Future<void> setDark() async {
    await _save('dark');
    emit(ThemeMode.dark);
  }

  Future<void> setLight() async {
    await _save('light');
    emit(ThemeMode.light);
  }

  Future<void> setSystem() async {
    await _save('system');
    emit(ThemeMode.system);
  }

  Future<void> toggle() async {
    if (isDark) {
      await setLight();
    } else {
      await setDark();
    }
  }

  bool get isDark => state == ThemeMode.dark;
}
