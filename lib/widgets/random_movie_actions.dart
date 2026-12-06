import 'package:flutter/material.dart';

import '../constants/app_sizes.dart';
import '../constants/app_strings.dart';

class RandomMovieActions extends StatelessWidget {
  final VoidCallback? onShuffle;
  final VoidCallback? onOpenDetail;

  const RandomMovieActions({
    super.key,
    required this.onShuffle,
    required this.onOpenDetail,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: onShuffle,
            child: const Text(AppStrings.randomMovieAgain),
          ),
        ),
        const SizedBox(width: AppSizes.spacingL),
        Expanded(
          child: ElevatedButton(
            onPressed: onOpenDetail,
            child: const Text(AppStrings.viewDetail),
          ),
        ),
      ],
    );
  }
}
