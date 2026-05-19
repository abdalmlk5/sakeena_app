import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:http/http.dart' as http;
import 'package:sakeena_app/core/utils/app_colors.dart';
import 'package:sakeena_app/core/utils/app_strings.dart';
import 'package:sakeena_app/core/utils/app_text_styles.dart';

class CitySearchResult {
  final String name;
  final String fullName;
  final double lat;
  final double lon;

  CitySearchResult({
    required this.name,
    required this.fullName,
    required this.lat,
    required this.lon,
  });
}

class CitySearchDialog extends StatefulWidget {
  const CitySearchDialog({super.key});

  @override
  State<CitySearchDialog> createState() => _CitySearchDialogState();
}

class _CitySearchDialogState extends State<CitySearchDialog> {
  final TextEditingController _controller = TextEditingController();
  List<CitySearchResult> _results = [];
  bool _isLoading = false;
  Timer? _debounce;

  @override
  void dispose() {
    _controller.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      if (query.length >= 2) {
        _search(query);
      } else {
        setState(() {
          _results = [];
          _isLoading = false;
        });
      }
    });
  }

  Future<void> _search(String query) async {
    setState(() => _isLoading = true);

    try {
      final lang = context.locale.languageCode;
      final url = Uri.parse(
        'https://nominatim.openstreetmap.org/search?q=$query&format=json&addressdetails=1&limit=8&accept-language=$lang&featuretype=city',
      );

      final response = await http
          .get(url, headers: {'User-Agent': 'SakeenaApp/1.0'})
          .timeout(const Duration(seconds: 8));

      if (response.statusCode == 200) {
        final List data = json.decode(response.body);
        setState(() {
          _results = data.map((item) {
            final addr = item['address'] as Map<String, dynamic>;
            final name =
                addr['city'] ??
                addr['town'] ??
                addr['village'] ??
                addr['municipality'] ??
                item['name'] ??
                item['display_name'].toString().split(',')[0];

            return CitySearchResult(
              name: name,
              fullName: item['display_name'],
              lat: double.parse(item['lat']),
              lon: double.parse(item['lon']),
            );
          }).toList();
        });
      }
    } catch (e) {
      log('Search error: $e', name: 'CitySearch', error: e);
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24.r)),
      insetPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 40.h),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(20.r),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // العنوان
            Text(
              AppStrings.homeSelectLocation,
              style: AppTextStyles.label.copyWith(
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20.h),

            // زرار الـ GPS
            GestureDetector(
              onTap: () => Navigator.pop(context, 'gps'),
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(
                    color: AppColors.goldAccent.withValues(alpha: 0.4),
                    width: 1.0,
                  ),
                  color: AppColors.goldAccent.withValues(alpha: 0.08),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.my_location_rounded,
                      size: 22.r,
                      color: AppColors.goldAccent,
                    ),
                    SizedBox(width: 12.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppStrings.homeUseGps,
                          style: AppTextStyles.label.copyWith(
                            fontSize: 14.sp,
                            color: AppColors.goldAccent,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          AppStrings.homeGpsSubtitle,
                          style: AppTextStyles.caption.copyWith(
                            fontSize: 11.sp,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 16.h),

            // فاصل "أو"
            Row(
              children: [
                Expanded(child: Divider(color: AppColors.divider)),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12.w),
                  child: Text(
                    AppStrings.homeOrSearch,
                    style: AppTextStyles.caption.copyWith(fontSize: 12.sp),
                  ),
                ),
                Expanded(child: Divider(color: AppColors.divider)),
              ],
            ),

            SizedBox(height: 12.h),

            // حقل البحث
            TextField(
              controller: _controller,
              style: AppTextStyles.label,
              onChanged: _onSearchChanged,
              decoration: InputDecoration(
                hintText: AppStrings.homeSearchCity,
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _isLoading
                    ? Padding(
                        padding: EdgeInsets.all(12.r),
                        child: SizedBox(
                          width: 18.r,
                          height: 18.r,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: AppColors.goldAccent,
                          ),
                        ),
                      )
                    : _controller.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear, size: 18),
                        onPressed: () {
                          _controller.clear();
                          _onSearchChanged('');
                        },
                      )
                    : null,
              ),
            ),

            // النتائج
            Flexible(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxHeight: 250.h),
                child:
                    _results.isEmpty &&
                        !_isLoading &&
                        _controller.text.length >= 2
                    ? Padding(
                        padding: EdgeInsets.symmetric(vertical: 20.h),
                        child: Text(
                          AppStrings.homeNoResults,
                          style: AppTextStyles.caption,
                        ),
                      )
                    : ListView.separated(
                        shrinkWrap: true,
                        itemCount: _results.length,
                        padding: EdgeInsets.only(top: 8.h),
                        separatorBuilder: (_, __) =>
                            Divider(height: 1, color: AppColors.divider),
                        itemBuilder: (context, index) {
                          final item = _results[index];
                          return ListTile(
                            leading: Icon(
                              Icons.location_city_rounded,
                              size: 20.r,
                              color: AppColors.onSurfaceVariantDim,
                            ),
                            title: Text(
                              item.name,
                              style: AppTextStyles.label.copyWith(
                                fontSize: 14.sp,
                              ),
                            ),
                            subtitle: Text(
                              item.fullName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.caption.copyWith(
                                fontSize: 11.sp,
                              ),
                            ),
                            onTap: () => Navigator.pop(context, item),
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 4.w,
                            ),
                          );
                        },
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
