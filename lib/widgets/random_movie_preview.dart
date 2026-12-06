import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';
import '../constants/app_strings.dart';
import '../models/movie.dart';
import 'poster_image.dart';
import 'rating_row.dart';

class RandomMoviePreview extends StatelessWidget {
  final Movie movie;

  const RandomMoviePreview({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PosterImage(
          url: movie.posterUrl,
          width: AppSizes.sheetPosterWidth,
          height: AppSizes.sheetPosterHeight,
        ),
        const SizedBox(width: AppSizes.spacingXl),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                movie.title,
                maxLines: AppSizes.titleMaxLines,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: kTextPrimary,
                  fontSize: AppSizes.fontSizeTitle,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: AppSizes.spacingXs),
              Text(movie.yearLabel, style: const TextStyle(color: kTextMuted)),
              const SizedBox(height: AppSizes.spacingM),
              RatingRow(hasRating: movie.hasRating, label: movie.ratingLabel),
              const SizedBox(height: AppSizes.spacingL),
              Text(
                movie.overview.trim().isEmpty
                    ? AppStrings.synopsisEmpty
                    : movie.overview,
                maxLines: AppSizes.overviewMaxLines,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: kTextSecondary),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
