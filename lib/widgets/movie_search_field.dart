import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';
import '../constants/app_strings.dart';

class MovieSearchField extends StatelessWidget {
  final TextEditingController controller;

  const MovieSearchField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      style: const TextStyle(color: kTextPrimary),
      decoration: InputDecoration(
        hintText: AppStrings.searchHint,
        hintStyle: const TextStyle(color: kTextMuted),
        prefixIcon: const Icon(Icons.search, color: kOrange),
        suffixIcon: controller.text.isEmpty
            ? null
            : IconButton(
                icon: const Icon(Icons.close, color: kTextMuted),
                onPressed: controller.clear,
              ),
        filled: true,
        fillColor: kCard,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusM),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
