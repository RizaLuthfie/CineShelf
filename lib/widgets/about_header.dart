import 'package:flutter/material.dart';

import '../constants/app_assets.dart';
import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';
import '../constants/app_strings.dart';

class AboutHeader extends StatelessWidget {
  const AboutHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(AppSizes.radiusXl),
          child: Image.asset(AppAssets.logo, width: AppSizes.aboutLogoWidth),
        ),
        const SizedBox(height: AppSizes.spacingXl),
        const Text(
          AppStrings.appName,
          style: TextStyle(
            color: kTextPrimary,
            fontSize: AppSizes.fontSizeDisplay,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: AppSizes.spacingXs),
        const Text(AppStrings.appVersion, style: TextStyle(color: kTextMuted)),
      ],
    );
  }
}
