import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';
import '../models/movie.dart';
import 'poster_image.dart';

class MovieCard extends StatelessWidget {
  final Movie movie;
  final VoidCallback onTap;
  final Widget? trailing;

  const MovieCard({
    super.key,
    required this.movie,
    required this.onTap,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final double posterWidth =
        MediaQuery.of(context).size.width * AppSizes.cardPosterWidthRatio;

    return Card(
      color: kCard,
      margin: const EdgeInsets.symmetric(vertical: AppSizes.spacingS),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSizes.radiusM),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.spacingL),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PosterImage(
                url: movie.posterUrl,
                width: posterWidth,
                height: posterWidth * AppSizes.posterHeightRatio,
              ),
              const SizedBox(width: AppSizes.spacingL),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      movie.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: kTextPrimary,
                        fontSize: AppSizes.fontSizeSubtitle,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: AppSizes.spacingXs),
                    Text(
                      movie.yearLabel,
                      style: const TextStyle(color: kTextMuted),
                    ),
                    const SizedBox(height: AppSizes.spacingM),
                    Row(
                      children: [
                        Icon(
                          movie.hasRating ? Icons.star : Icons.star_border,
                          color: movie.hasRating ? kOrange : kTextFaint,
                          size: AppSizes.iconS,
                        ),
                        const SizedBox(width: AppSizes.spacingXs),
                        Flexible(
                          child: Text(
                            movie.ratingLabel,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: movie.hasRating
                                  ? kTextPrimary
                                  : kTextMuted,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              ?trailing,
            ],
          ),
        ),
      ),
    );
  }
}
