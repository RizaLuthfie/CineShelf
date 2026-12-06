import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';
import '../constants/app_strings.dart';
import '../models/movie.dart';
import 'poster_image.dart';
import 'rating_row.dart';

class DetailInfo extends StatelessWidget {
  final Movie movie;

  const DetailInfo({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    final double posterWidth =
        MediaQuery.of(context).size.width * AppSizes.detailPosterWidthRatio;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: PosterImage(
            url: movie.posterUrl,
            width: posterWidth,
            height: posterWidth * AppSizes.posterHeightRatio,
          ),
        ),
        const SizedBox(height: AppSizes.spacingXl),
        Text(
          movie.title,
          style: const TextStyle(
            color: kTextPrimary,
            fontSize: AppSizes.fontSizeHeadline,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: AppSizes.spacingXs),
        Text(movie.yearLabel, style: const TextStyle(color: kTextMuted)),
        const SizedBox(height: AppSizes.spacingM),
        RatingRow(
          hasRating: movie.hasRating,
          label: movie.hasRating
              ? AppStrings.ratingOutOfTen(movie.ratingLabel)
              : movie.ratingLabel,
          iconSize: AppSizes.iconM,
          singleLine: false,
        ),
        if (movie.director.isNotEmpty) ...[
          const SizedBox(height: AppSizes.spacingM),
          Text(
            AppStrings.director(movie.director),
            style: const TextStyle(color: kTextSecondary),
          ),
        ],
        const SizedBox(height: AppSizes.spacingL),
        Wrap(
          spacing: AppSizes.spacingM,
          runSpacing: AppSizes.spacingXs,
          children: movie.genres
              .map(
                (genre) => Chip(
                  label: Text(genre),
                  backgroundColor: kCard,
                  side: const BorderSide(color: kOrange),
                  labelStyle: const TextStyle(color: kTextPrimary),
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}
