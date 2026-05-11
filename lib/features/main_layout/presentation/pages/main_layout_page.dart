import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sakeena_app/config/di/di.dart';
import 'package:sakeena_app/features/adhkar/presentation/pages/adhkar_page.dart';
import 'package:sakeena_app/features/hadith/presentation/pages/hadith_page.dart';
import 'package:sakeena_app/features/home/presentation/pages/home_page.dart';
import 'package:sakeena_app/features/main_layout/presentation/cubit/main_layout_cubit.dart';
import 'package:sakeena_app/features/main_layout/presentation/widgets/bottom_nav_bar.dart';
import 'package:sakeena_app/features/profile/presentation/pages/profile_page.dart';
import 'package:sakeena_app/features/quran/presentation/pages/quran_page.dart';

class MainNavigationPage extends StatelessWidget {
  const MainNavigationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<MainNavigationCubit>(),
      child: BlocBuilder<MainNavigationCubit, MainNavigationState>(
        builder: (context, state) {
          return Scaffold(
            body: IndexedStack(
              index: state.index,
              children: const [
                HomePage(),
                QuranPage(),
                HadithPage(),
                AdhkarPage(),
                ProfilePage(),
              ],
            ),
            bottomNavigationBar: BottomNavBar(
              currentIndex: state.index,
              onTap: (index) =>
                  context.read<MainNavigationCubit>().changeTab(index),
            ),
          );
        },
      ),
    );
  }
}
