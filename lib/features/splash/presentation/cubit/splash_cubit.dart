import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/utils/app_keys.dart';

part 'splash_state.dart';

@injectable
class SplashCubit extends Cubit<SplashState> {
  final SharedPreferences _prefs;

  SplashCubit(this._prefs) : super(SplashInitial());

  Future<void> initialize() async {
    emit(SplashLoading());

    await Future.wait([
      Future.delayed(const Duration(milliseconds: 2500)),
      // Any other initialization logic can go here
    ]);

    final bool onboardingDone = _prefs.getBool(AppKeys.onboardingKey) ?? false;

    if (onboardingDone) {
      emit(SplashNavigateToHome());
    } else {
      emit(SplashNavigateToOnboarding());
    }
  }
}
