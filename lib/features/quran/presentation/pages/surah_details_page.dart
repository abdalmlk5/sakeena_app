import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sakeena_app/core/utils/app_colors.dart';
import 'package:sakeena_app/core/utils/app_text_styles.dart';

import '../../domain/entities/surah.dart';
import '../cubit/quran_cubit.dart';
import '../cubit/quran_state.dart';

class SurahDetailsPage extends StatelessWidget {
  final Surah surah;

  const SurahDetailsPage({super.key, required this.surah});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => QuranCubit()..loadSurahDetail(surah.number),
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          title: Text(surah.name, style: AppTextStyles.arabicDisplay),
          backgroundColor: AppColors.background,
          elevation: 0,
          centerTitle: true,
        ),
        body: BlocBuilder<QuranCubit, QuranState>(
          builder: (context, state) {
            if (state is QuranLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is QuranError) {
              return Center(child: Text(state.message));
            } else if (state is QuranLoaded && state.ayahs != null) {
              return ListView.builder(
                padding: EdgeInsets.all(16.r),
                itemCount: state.ayahs!.length,
                itemBuilder: (context, index) {
                  final ayah = state.ayahs![index];
                  return _AyahCard(ayah: ayah, isFirst: index == 0);
                },
              );
            }
            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}

class _AyahCard extends StatelessWidget {
  final Ayah ayah;
  final bool isFirst;

  const _AyahCard({required this.ayah, required this.isFirst});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (isFirst &&
            ayah.numberInSurah == 1 &&
            ayah.text.contains("بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ") &&
            ayah.text.length > 30)
          // Handling potential double Bismillah if it's part of the text but we want to show it specially
          const SizedBox.shrink(),

        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 16.w),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: AppColors.outline.withValues(alpha: 0.1),
              ),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: EdgeInsets.all(8.r),
                    decoration: BoxDecoration(
                      color: AppColors.goldAccent.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '${ayah.numberInSurah}',
                      style: AppTextStyles.label.copyWith(
                        color: AppColors.goldAccent,
                        fontSize: 12.sp,
                      ),
                    ),
                  ),
                  const Spacer(),
                ],
              ),
              SizedBox(height: 12.h),
              Text(
                ayah.text,
                textAlign: TextAlign.right,
                style: AppTextStyles.displaySpiritual.copyWith(
                  fontSize: 24.sp,
                  height: 2.0,
                  color: AppColors.onSurface,
                ),
                textDirection: TextDirection.rtl,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
