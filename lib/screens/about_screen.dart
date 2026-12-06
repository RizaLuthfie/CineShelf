import 'package:flutter/material.dart';

import '../constants/app_sizes.dart';
import '../constants/app_strings.dart';
import '../widgets/about_description.dart';
import '../widgets/about_header.dart';
import '../widgets/tmdb_attribution_card.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          AppStrings.aboutTitle,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(AppSizes.spacingXxl),
        child: Column(
          children: [
            AboutHeader(),
            SizedBox(height: AppSizes.spacingXl),
            AboutDescription(),
            SizedBox(height: AppSizes.spacingXxxl),
            TmdbAttributionCard(),
          ],
        ),
      ),
    );
  }
}
