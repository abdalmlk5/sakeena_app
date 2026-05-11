import 'package:flutter/material.dart';
import 'package:sakeena_app/core/utils/app_strings.dart';
import 'package:sakeena_app/features/main_layout/presentation/widgets/navigation_placeholder_body.dart';

class QuranPage extends StatelessWidget {
  const QuranPage({super.key});

  @override
  Widget build(BuildContext context) {
    return NavigationPlaceholderBody(
      icon: Icons.menu_book_rounded,
      title: AppStrings.quran,
      subtitle: AppStrings.quranSubtitle,
    );
  }
}
