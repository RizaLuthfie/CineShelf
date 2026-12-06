import 'package:flutter/material.dart';

import '../constants/app_sizes.dart';
import '../models/movie_category.dart';
import 'category_chip.dart';

class CategoryChips extends StatelessWidget {
  final MovieCategory? selected;
  final ValueChanged<MovieCategory> onSelected;

  const CategoryChips({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSizes.spacingXl,
        AppSizes.spacingXs,
        AppSizes.spacingXl,
        AppSizes.spacingXxs,
      ),
      child: Row(
        children: [
          Expanded(
            child: CategoryChip(
              label: 'Populer',
              selected: selected == MovieCategory.popular,
              onSelected: () => onSelected(MovieCategory.popular),
            ),
          ),
          const SizedBox(width: AppSizes.spacingM),
          Expanded(
            child: CategoryChip(
              label: 'Rating Tertinggi',
              selected: selected == MovieCategory.topRated,
              onSelected: () => onSelected(MovieCategory.topRated),
            ),
          ),
          const SizedBox(width: AppSizes.spacingM),
          Expanded(
            child: CategoryChip(
              label: 'Sedang Tayang',
              selected: selected == MovieCategory.nowPlaying,
              onSelected: () => onSelected(MovieCategory.nowPlaying),
            ),
          ),
        ],
      ),
    );
  }
}
