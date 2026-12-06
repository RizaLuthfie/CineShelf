import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';

class RandomMovieButton extends StatelessWidget {
  final VoidCallback onTap;

  const RandomMovieButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Film acak',
      button: true,
      child: Tooltip(
        message: 'Film acak',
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
                    'Acak',
                    maxLines: 1,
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
