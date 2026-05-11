import 'package:flutter/material.dart';
import 'package:sakeena_app/core/utils/app_strings.dart';
import 'package:sakeena_app/features/main_layout/presentation/widgets/navigation_placeholder_body.dart';

class AdhkarPage extends StatelessWidget {
  const AdhkarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return NavigationPlaceholderBody(
      icon: Icons.waves_rounded, // Fixed: lowered case 'w'
      title: AppStrings.adhkar,
      subtitle: AppStrings.adhkarSubtitle,
    );
  }
}
