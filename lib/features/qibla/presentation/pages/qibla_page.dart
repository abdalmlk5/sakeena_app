import 'dart:math' as math;

import 'package:adhan/adhan.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sakeena_app/core/utils/app_colors.dart';
import 'package:sakeena_app/core/utils/app_strings.dart';
import 'package:sakeena_app/core/utils/app_text_styles.dart';
import 'package:sakeena_app/features/home/presentation/cubit/location_cubit.dart';
import 'package:sakeena_app/features/home/presentation/cubit/location_state.dart';

class QiblaPage extends StatefulWidget {
  const QiblaPage({super.key});

  @override
  State<QiblaPage> createState() => _QiblaPageState();
}

class _QiblaPageState extends State<QiblaPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(AppStrings.qiblaTitle, style: AppTextStyles.headlineUI),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: BlocBuilder<LocationCubit, LocationState>(
        builder: (context, state) {
          if (state is LocationLoaded) {
            final qiblaDirection = Qibla(
              Coordinates(state.latitude, state.longitude),
            ).direction;

            return StreamBuilder<CompassEvent>(
              stream: FlutterCompass.events,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                }

                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                double? direction = snapshot.data?.heading;

                if (direction == null) {
                  return Center(child: Text(AppStrings.qiblaNoSensor));
                }

                // Calculate the rotation for the needle
                // direction is the device heading (0 is North)
                // qiblaDirection is the angle from North to Mecca
                double angle = (qiblaDirection - direction) * (math.pi / 180);

                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        state.cityName,
                        style: AppTextStyles.label.copyWith(
                          color: AppColors.goldAccent,
                        ),
                      ),
                      SizedBox(height: 40.h),
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          // Compass Background
                          Container(
                            width: 300.r,
                            height: 300.r,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: AppColors.goldAccent.withValues(
                                  alpha: 0.2,
                                ),
                                width: 2,
                              ),
                            ),
                            child: Transform.rotate(
                              angle: (direction * (math.pi / 180) * -1),
                              child: _buildCompassDial(),
                            ),
                          ),
                          // Qibla Needle
                          Transform.rotate(angle: angle, child: _buildNeedle()),
                          // Center Point
                          Container(
                            width: 12.r,
                            height: 12.r,
                            decoration: BoxDecoration(
                              color: AppColors.goldAccent,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 60.h),
                      Text(
                        '${qiblaDirection.toStringAsFixed(1)}°',
                        style: AppTextStyles.displaySpiritual.copyWith(
                          color: AppColors.goldAccent,
                        ),
                      ),
                      Text(
                        AppStrings.qiblaDirectionLabel,
                        style: AppTextStyles.caption,
                      ),
                    ],
                  ),
                );
              },
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }

  Widget _buildCompassDial() {
    return Stack(
      alignment: Alignment.center,
      children: [
        _DialText(
          top: 10,
          child: Text(
            'N',
            style: AppTextStyles.label.copyWith(color: AppColors.compassNorth),
          ),
        ),
        _DialText(bottom: 10, child: Text('S', style: AppTextStyles.label)),
        _DialText(right: 10, child: Text('E', style: AppTextStyles.label)),
        _DialText(left: 10, child: Text('W', style: AppTextStyles.label)),
      ],
    );
  }

  Widget _buildNeedle() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.mosque_rounded, size: 40.r, color: AppColors.goldAccent),
        Container(
          width: 4.w,
          height: 120.h,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppColors.goldAccent,
                AppColors.goldAccent.withValues(alpha: 0.1),
              ],
            ),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ],
    );
  }
}

class _DialText extends StatelessWidget {
  final double? top, bottom, left, right;
  final Widget child;
  const _DialText({
    this.top,
    this.bottom,
    this.left,
    this.right,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: top,
      bottom: bottom,
      left: left,
      right: right,
      child: child,
    );
  }
}
