import 'package:flutter/material.dart';
import 'package:sakeena_app/core/utils/app_strings.dart';
import 'package:sakeena_app/features/main_layout/presentation/widgets/navigation_placeholder_body.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return NavigationPlaceholderBody(
      icon: Icons.home_rounded,
      title: AppStrings.home,
      subtitle: AppStrings.homeSubtitle,
    );
  }
}
