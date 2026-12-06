import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kNavy,
      appBar: AppBar(
        title: const Text(
          'Tentang Aplikasi',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSizes.spacingXxl),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(AppSizes.radiusXl),
              child: Image.asset(
                'assets/icon/logo.png',
                width: AppSizes.aboutLogoWidth,
              ),
            ),
            const SizedBox(height: AppSizes.spacingXl),
            const Text(
              'CineShelf',
              style: TextStyle(
                color: kTextPrimary,
                fontSize: AppSizes.fontSizeDisplay,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: AppSizes.spacingXs),
            const Text('Versi 1.0.0', style: TextStyle(color: kTextMuted)),
            const SizedBox(height: AppSizes.spacingXl),
            const Text(
              'Aplikasi katalog film untuk melihat film populer, mencari film, '
              'dan menyimpan film ke daftar tonton.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: kTextSecondary,
                height: AppSizes.lineHeight,
              ),
            ),
            const SizedBox(height: AppSizes.spacingL),
            const Text(
              'Dibuat oleh Riza Luthfie Rusmana',
              style: TextStyle(color: kOrange, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: AppSizes.spacingXxxl),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSizes.spacingXl),
              decoration: BoxDecoration(
                color: kCard,
                borderRadius: BorderRadius.circular(AppSizes.radiusM),
              ),
              child: Column(
                children: [
                  SvgPicture.asset(
                    'assets/images/tmdb_logo.svg',
                    width: AppSizes.tmdbLogoWidth,
                  ),
                  const SizedBox(height: AppSizes.spacingXl),
                  const Text(
                    'This product uses the TMDB API but is not endorsed or certified by TMDB.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: kTextSecondary,
                      height: AppSizes.lineHeight,
                    ),
                  ),
                  const SizedBox(height: AppSizes.spacingM),
                  const Text(
                    'Data film dan poster disediakan oleh TMDB.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: kTextMuted),
                  ),
                  const SizedBox(height: AppSizes.spacingM),
                  const Text(
                    'Sebagian film dapat memuat materi untuk dewasa.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: kTextMuted),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
