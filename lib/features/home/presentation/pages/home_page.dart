import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sakeena_app/config/di/di.dart';

import '../cubit/prayer_cubit.dart';
import '../screens/home_tab_screen.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<PrayerCubit>(),
      child: const HomeTabScreen(),
    );
  }
}
