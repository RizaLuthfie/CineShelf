import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';

class RatingRow extends StatelessWidget {
  final bool hasRating;
  final String label;
  final double iconSize;
  final bool singleLine;

  const RatingRow({
    super.key,
    required this.hasRating,
    required this.label,
    this.iconSize = AppSizes.iconS,
    this.singleLine = true,
  });

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(color: hasRating ? kTextPrimary : kTextMuted);

    return Row(
      children: [
        Icon(
          hasRating ? Icons.star : Icons.star_border,
          color: hasRating ? kOrange : kTextFaint,
          size: iconSize,
        ),
        const SizedBox(width: AppSizes.spacingXs),
        if (singleLine)
          Flexible(
            child: Text(
              label,
              maxLines: AppSizes.singleLineMaxLines,
              overflow: TextOverflow.ellipsis,
              style: style,
            ),
          )
        else
          Text(label, style: style),
      ],
    );
  }
}
