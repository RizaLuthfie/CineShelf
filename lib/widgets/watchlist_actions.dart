import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';
import '../constants/app_strings.dart';

class WatchlistActions extends StatelessWidget {
  final bool watched;
  final VoidCallback onToggleWatched;
  final VoidCallback onRemove;

  const WatchlistActions({
    super.key,
    required this.watched,
    required this.onToggleWatched,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              icon: Icon(
                watched ? Icons.check_circle : Icons.check_circle_outline,
                color: watched ? kOrange : kTextMuted,
              ),
              onPressed: onToggleWatched,
            ),
            IconButton(
              icon: const Icon(Icons.delete_outline, color: kTextMuted),
              onPressed: onRemove,
            ),
          ],
        ),
        if (watched)
          const Text(
            AppStrings.watched,
            style: TextStyle(color: kOrange, fontSize: AppSizes.fontSizeSmall),
          ),
      ],
    );
  }
}
