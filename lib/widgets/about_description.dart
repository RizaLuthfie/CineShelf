import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';
import '../constants/app_strings.dart';

class AboutDescription extends StatelessWidget {
  const AboutDescription({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        Text(
          AppStrings.aboutDescription,
          textAlign: TextAlign.center,
          style: TextStyle(color: kTextSecondary, height: AppSizes.lineHeight),
        ),
        SizedBox(height: AppSizes.spacingL),
        Text(
          AppStrings.aboutAuthor,
          style: TextStyle(color: kOrange, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
