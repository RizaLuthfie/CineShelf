import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';
import '../constants/app_strings.dart';

class RandomMovieButton extends StatelessWidget {
  final VoidCallback onTap;

  const RandomMovieButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: AppStrings.randomMovie,
      button: true,
      child: Tooltip(
        message: AppStrings.randomMovie,
        excludeFromSemantics: true,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppSizes.radiusM),
          child: const ExcludeSemantics(
            child: SizedBox(
              width: AppSizes.randomButtonSize,
              height: AppSizes.randomButtonSize,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.casino_outlined, color: kOrange),
                  SizedBox(height: AppSizes.spacingXxs),
                  Text(
                    AppStrings.randomMovieButton,
                    maxLines: AppSizes.singleLineMaxLines,
                    style: TextStyle(
                      color: kTextSecondary,
                      fontSize: AppSizes.fontSizeCaption,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
