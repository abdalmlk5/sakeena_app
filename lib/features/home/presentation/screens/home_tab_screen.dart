import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sakeena_app/core/utils/app_colors.dart';
import 'package:sakeena_app/core/utils/app_strings.dart';
import 'package:sakeena_app/core/utils/app_text_styles.dart';
import 'package:sakeena_app/core/widgets/geometric_pattern_painter.dart';
import 'package:sakeena_app/features/home/presentation/cubit/prayer_cubit.dart';
import 'package:sakeena_app/features/home/presentation/cubit/prayer_state.dart';
import 'package:sakeena_app/features/home/presentation/widgets/cache_expired_screen.dart';
import 'package:sakeena_app/features/home/presentation/widgets/city_search_dialog.dart';
import 'package:sakeena_app/features/home/presentation/widgets/location_header.dart';
import 'package:sakeena_app/features/home/presentation/widgets/manual_location_required.dart';
import 'package:sakeena_app/features/home/presentation/widgets/prayer_accordion_list.dart';
import 'package:sakeena_app/features/home/presentation/widgets/sky_hero_card.dart';

class HomeTabScreen extends StatefulWidget {
  const HomeTabScreen({super.key});

  @override
  State<HomeTabScreen> createState() => _HomeTabScreenState();
}

class _HomeTabScreenState extends State<HomeTabScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final prayerCubit = context.read<PrayerCubit>();

      // Listen for location changes
      prayerCubit.locationChangedStream.listen((event) {
        if (!mounted) return;
        _showLocationChangedDialog(event);
      });

      // Listen for error messages (e.g. failed to load new location times)
      prayerCubit.errorMessageStream.listen((msg) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                Icon(Icons.wifi_off_rounded, color: Colors.white, size: 18.r),
                SizedBox(width: 8.w),
                Expanded(
                  child: Text(
                    msg,
                    style: AppTextStyles.amiri(
                      fontSize: 13,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
            backgroundColor: AppColors.error.withValues(alpha: 0.9),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.r),
            ),
            margin: EdgeInsets.fromLTRB(16.w, 0, 16.w, 80.h),
            duration: const Duration(seconds: 4),
          ),
        );
      });
    });
  }

  void _showLocationChangedDialog(LocationChangedEvent event) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
        backgroundColor: AppColors.surface,
        child: Padding(
          padding: EdgeInsets.all(24.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // أيقونة
              Container(
                width: 56.r,
                height: 56.r,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.goldAccent.withValues(alpha: 0.1),
                  border: Border.all(
                    color: AppColors.goldAccent.withValues(alpha: 0.3),
                  ),
                ),
                child: Icon(
                  Icons.location_on_rounded,
                  size: 28.r,
                  color: AppColors.goldAccent,
                ),
              ),

              SizedBox(height: 16.h),

              // العنوان
              Text(
                AppStrings.homeLocationDetectedTitle,
                style: AppTextStyles.arabicDisplay.copyWith(fontSize: 18.sp),
                textAlign: TextAlign.center,
              ),

              SizedBox(height: 10.h),

              // الرسالة
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: AppTextStyles.body.copyWith(
                    fontSize: 14.sp,
                    color: AppColors.onSurfaceVariantDim,
                  ),
                  children: [
                    TextSpan(text: AppStrings.homeLocationDetectedMsg1),
                    TextSpan(
                      text: event.oldCity,
                      style: TextStyle(
                        color: AppColors.onSurface,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    TextSpan(text: AppStrings.homeLocationDetectedMsg2),
                    TextSpan(
                      text: event.newCity,
                      style: TextStyle(
                        color: AppColors.goldAccent,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    TextSpan(text: AppStrings.homeLocationDetectedMsg3),
                  ],
                ),
              ),

              SizedBox(height: 24.h),

              // زرار "نعم — حمّل الجديد"
              SizedBox(
                width: double.infinity,
                height: 48.h,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    context.read<PrayerCubit>().confirmLocationChange(
                      newLat: event.newLat,
                      newLng: event.newLng,
                      newCity: event.newCity,
                    );
                  },
                  child: Text(
                    AppStrings.homeLocationDownloadBtn(event.newCity),
                  ),
                ),
              ),

              SizedBox(height: 8.h),

              // زرار "لأ — ابقَ على الحالي"
              SizedBox(
                width: double.infinity,
                height: 44.h,
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: AppColors.outline, width: 0.5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                  ),
                  child: Text(
                    AppStrings.homeLocationKeepBtn(event.oldCity),
                    style: AppTextStyles.label.copyWith(
                      fontSize: 13.sp,
                      color: AppColors.onSurfaceVariantDim,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: GeometricPatternPainter(
                patternColor: AppColors.goldAccent,
                opacity: 0.12,
              ),
            ),
          ),
          BlocBuilder<PrayerCubit, PrayerState>(
            builder: (context, state) {
              // 1. أولاً: التحقق من التحميل (فقط لو مفيش داتا محملة أصلاً)
              final isDataLoaded =
                  state is PrayerLoaded || state is PrayerPrefetchingBackground;

              if (!isDataLoaded && state is PrayerLoading) {
                String loadingMessage = AppStrings.homeLoading;

                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(height: 48.h),
                      CircularProgressIndicator(
                        color: AppColors.goldAccent,
                        strokeWidth: 2,
                      ),
                      SizedBox(height: 16.h),
                      Text(
                        loadingMessage,
                        style: AppTextStyles.caption.copyWith(
                          fontSize: 13.sp,
                          color: AppColors.onSurfaceVariantDim,
                        ),
                      ),
                    ],
                  ),
                );
              }

              // 2. ثانياً: الحالات الخاصة (يدوي أو كاش منتهي)
              if (state is PrayerManualLocationRequired) {
                return ManualLocationRequired(
                  onSelectCity: () => _showLocationDialog(context),
                );
              }

              if (state is PrayerCacheExpiredNoInternet) {
                return CacheExpiredScreen(
                  lastKnownToday: state.lastKnownToday,
                  onRetry: () => context.read<PrayerCubit>().initLocation(),
                );
              }

              if (state is PrayerError) {
                final isLocationError = state.isLocationError;
                final errorMsg = isLocationError
                    ? AppStrings.homeLocationError
                    : AppStrings.someThingWentWrong;

                return Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 40.w),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: EdgeInsets.all(28.r),
                          decoration: BoxDecoration(
                            color: AppColors.goldAccent.withValues(alpha: 0.08),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.location_off_rounded,
                            size: 72.r,
                            color: AppColors.goldAccent.withValues(alpha: 0.6),
                          ),
                        ),
                        SizedBox(height: 32.h),
                        Text(
                          errorMsg,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.body.copyWith(
                            fontSize: 16.sp,
                            color: AppColors.onSurface.withValues(alpha: 0.95),
                            height: 1.6,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: 40.h),
                        _buildRetryButton(context),
                      ],
                    ),
                  ),
                );
              }

              if (state is PrayerLoaded ||
                  state is PrayerPrefetchingBackground) {
                final loadedState = state as PrayerLoaded;
                return SafeArea(
                  child: RefreshIndicator(
                    onRefresh: () =>
                        context.read<PrayerCubit>().onPullToRefresh(),
                    color: AppColors.goldAccent,
                    backgroundColor: AppColors.surface,
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(
                        parent: AlwaysScrollableScrollPhysics(),
                      ),
                      child: Column(
                        children: [
                          SizedBox(height: 12.h),
                          LocationHeader(
                            cityName: loadedState.cityName,
                            onChangeTap: () => _showLocationDialog(context),
                          ),
                          if (state is PrayerPrefetchingBackground)
                            LinearProgressIndicator(
                              backgroundColor: Colors.transparent,
                              color: AppColors.goldAccent.withValues(
                                alpha: 0.5,
                              ),
                              minHeight: 2,
                            ),
                          SizedBox(height: 16.h),
                          SkyHeroCard(today: loadedState.today),
                          SizedBox(height: 24.h),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 24.w),
                            child: Row(
                              children: [
                                Container(
                                  width: 4.w,
                                  height: 16.h,
                                  decoration: BoxDecoration(
                                    color: AppColors.goldAccent,
                                    borderRadius: BorderRadius.circular(2.r),
                                  ),
                                ),
                                SizedBox(width: 8.w),
                                Text(
                                  AppStrings.homePrayerSettings,
                                  style: AppTextStyles.label.copyWith(
                                    fontSize: 15.sp,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 12.h),
                          PrayerAccordionList(
                            today: loadedState.today,
                            settings: loadedState.notifSettings,
                            onSettingsChanged: (s) => context
                                .read<PrayerCubit>()
                                .updateNotifSettings(s),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }

              return const SizedBox.shrink();
            },
          ),
        ],
      ),
    );
  }

  Widget _buildRetryButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56.h,
      child: ElevatedButton(
        onPressed: () => context.read<PrayerCubit>().initLocation(),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.goldAccent,
          foregroundColor: Colors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
          elevation: 0,
        ),
        child: Text(
          AppStrings.homeRetry,
          style: AppTextStyles.label.copyWith(
            fontSize: 17.sp,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }

  void _showLocationDialog(BuildContext context) async {
    final result = await showDialog(
      context: context,
      builder: (context) => const CitySearchDialog(),
    );

    if (result == 'gps') {
      if (context.mounted) {
        context.read<PrayerCubit>().switchToGpsMode();
      }
    } else if (result is CitySearchResult) {
      if (context.mounted) {
        context.read<PrayerCubit>().onManualCitySelected(
          result.name,
          result.lat,
          result.lon,
        );
      }
    }
  }
}
