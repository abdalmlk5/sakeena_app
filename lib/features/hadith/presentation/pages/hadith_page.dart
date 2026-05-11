import 'package:flutter/material.dart';
import 'package:sakeena_app/core/utils/app_strings.dart';
import 'package:sakeena_app/features/main_layout/presentation/widgets/navigation_placeholder_body.dart';

class HadithPage extends StatelessWidget {
  const HadithPage({super.key});

  @override
  Widget build(BuildContext context) {
    return NavigationPlaceholderBody(
      icon: Icons.auto_stories_rounded,
      title: AppStrings.hadith,
      subtitle: AppStrings.hadithSubtitle,
    );
  }
}
