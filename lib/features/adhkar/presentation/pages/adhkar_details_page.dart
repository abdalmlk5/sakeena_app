import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sakeena_app/core/utils/app_colors.dart';
import 'package:sakeena_app/core/utils/app_text_styles.dart';

import '../../domain/entities/dhikr.dart';
import '../cubit/adhkar_cubit.dart';
import '../cubit/adhkar_state.dart';

class AdhkarDetailsPage extends StatefulWidget {
  final String categoryTitle;

  const AdhkarDetailsPage({super.key, required this.categoryTitle});

  @override
  State<AdhkarDetailsPage> createState() => _AdhkarDetailsPageState();
}

class _StatefulDhikr {
  final Dhikr dhikr;
  int currentCount;

  _StatefulDhikr(this.dhikr) : currentCount = dhikr.count;
}

class _AdhkarDetailsPageState extends State<AdhkarDetailsPage> {
  List<_StatefulDhikr>? _items;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(widget.categoryTitle, style: AppTextStyles.headlineUI),
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: true,
      ),
      body: BlocConsumer<AdhkarCubit, AdhkarState>(
        listener: (context, state) {
          if (state is AdhkarLoaded) {
            setState(() {
              _items = state.adhkar.map((e) => _StatefulDhikr(e)).toList();
            });
          }
        },
        builder: (context, state) {
          if (state is AdhkarLoading || _items == null) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is AdhkarError) {
            return Center(child: Text(state.message));
          }

          return ListView.separated(
            padding: EdgeInsets.all(20.r),
            itemCount: _items!.length,
            separatorBuilder: (context, index) => SizedBox(height: 16.h),
            itemBuilder: (context, index) {
              final item = _items![index];
              return _DhikrCard(
                item: item,
                onTap: () {
                  if (item.currentCount > 0) {
                    setState(() {
                      item.currentCount--;
                    });
                  }
                },
                onReset: () {
                  setState(() {
                    item.currentCount = item.dhikr.count;
                  });
                },
              );
            },
          );
        },
      ),
    );
  }
}

class _DhikrCard extends StatelessWidget {
  final _StatefulDhikr item;
  final VoidCallback onTap;
  final VoidCallback onReset;

  const _DhikrCard({
    required this.item,
    required this.onTap,
    required this.onReset,
  });

  @override
  Widget build(BuildContext context) {
    final isDone = item.currentCount == 0;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24.r),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: EdgeInsets.all(20.r),
        decoration: BoxDecoration(
          color: isDone
              ? AppColors.success.withValues(alpha: 0.1)
              : AppColors.surface,
          borderRadius: BorderRadius.circular(24.r),
          border: Border.all(
            color: isDone
                ? AppColors.success.withValues(alpha: 0.3)
                : AppColors.outline.withValues(alpha: 0.1),
            width: 1.5,
          ),
        ),
        child: Column(
          children: [
            Text(
              item.dhikr.text,
              textAlign: TextAlign.center,
              style: AppTextStyles.displaySpiritual.copyWith(
                fontSize: 22.sp,
                height: 1.8,
                color: AppColors.onSurface,
              ),
              textDirection: TextDirection.rtl,
            ),
            if (item.dhikr.description != null &&
                item.dhikr.description!.isNotEmpty) ...[
              SizedBox(height: 12.h),
              Text(
                item.dhikr.description!,
                textAlign: TextAlign.center,
                style: AppTextStyles.label.copyWith(
                  color: AppColors.onSurfaceVariant,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
            SizedBox(height: 20.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: onReset,
                  icon: Icon(
                    Icons.refresh_rounded,
                    color: AppColors.onSurfaceVariantDim,
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 24.w,
                    vertical: 8.h,
                  ),
                  decoration: BoxDecoration(
                    color: isDone
                        ? AppColors.success
                        : AppColors.goldAccent.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Text(
                    isDone ? '✓' : '${item.currentCount}',
                    style: AppTextStyles.headlineUI.copyWith(
                      color: isDone ? Colors.white : AppColors.goldAccent,
                      fontSize: 18.sp,
                    ),
                  ),
                ),
                SizedBox(width: 48.w), // Spacer for balance
              ],
            ),
          ],
        ),
      ),
    );
  }
}
