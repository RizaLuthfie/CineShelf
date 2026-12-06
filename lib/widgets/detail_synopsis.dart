import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';
import '../constants/app_strings.dart';
import 'section_title.dart';

class DetailSynopsis extends StatelessWidget {
  final String overview;

  const DetailSynopsis({super.key, required this.overview});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionTitle(text: AppStrings.synopsisTitle),
        const SizedBox(height: AppSizes.spacingS),
        Text(
          overview.trim().isEmpty ? AppStrings.synopsisEmpty : overview,
          style: const TextStyle(
            color: kTextSecondary,
            height: AppSizes.lineHeight,
          ),
        ),
      ],
    );
  }
}
