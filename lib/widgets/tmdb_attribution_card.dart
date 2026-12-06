import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../constants/app_assets.dart';
import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';
import '../constants/app_strings.dart';

class TmdbAttributionCard extends StatelessWidget {
  const TmdbAttributionCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSizes.spacingXl),
      decoration: BoxDecoration(
        color: kCard,
        borderRadius: BorderRadius.circular(AppSizes.radiusM),
      ),
      child: Column(
        children: [
          SvgPicture.asset(AppAssets.tmdbLogo, width: AppSizes.tmdbLogoWidth),
          const SizedBox(height: AppSizes.spacingXl),
          const Text(
            AppStrings.tmdbAttribution,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: kTextSecondary,
              height: AppSizes.lineHeight,
            ),
          ),
          const SizedBox(height: AppSizes.spacingM),
          const Text(
            AppStrings.tmdbDataSource,
            textAlign: TextAlign.center,
            style: TextStyle(color: kTextMuted),
          ),
          const SizedBox(height: AppSizes.spacingM),
          const Text(
            AppStrings.adultContentNote,
            textAlign: TextAlign.center,
            style: TextStyle(color: kTextMuted),
          ),
        ],
      ),
    );
  }
}
