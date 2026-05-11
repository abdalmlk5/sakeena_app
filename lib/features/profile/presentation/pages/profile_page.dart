import 'package:flutter/material.dart';
import 'package:sakeena_app/core/utils/app_strings.dart';
import 'package:sakeena_app/features/main_layout/presentation/widgets/navigation_placeholder_body.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return NavigationPlaceholderBody(
      icon: Icons.person_outline_rounded,
      title: AppStrings.profile,
      subtitle: AppStrings.profileSubtitle,
    );
  }
}
