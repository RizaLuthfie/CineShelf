import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';

class SectionTitle extends StatelessWidget {
  final String text;

  const SectionTitle({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        color: kTextPrimary,
        fontSize: AppSizes.fontSizeSubtitle,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
