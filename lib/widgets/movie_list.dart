import 'package:flutter/material.dart';

import '../constants/app_sizes.dart';
import '../models/movie.dart';
import 'movie_card.dart';

class MovieList extends StatelessWidget {
  final List<Movie> movies;
  final ScrollController controller;
  final bool isLoadingMore;
  final ValueChanged<Movie> onMovieTap;

  const MovieList({
    super.key,
    required this.movies,
    required this.controller,
    required this.isLoadingMore,
    required this.onMovieTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      controller: controller,
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.spacingXl),
      itemCount: isLoadingMore ? movies.length + 1 : movies.length,
      itemBuilder: (context, index) {
        if (index == movies.length) {
          return const Padding(
            padding: EdgeInsets.all(AppSizes.spacingXl),
            child: Center(
              child: SizedBox(
                width: AppSizes.loaderSize,
                height: AppSizes.loaderSize,
                child: CircularProgressIndicator(
                  strokeWidth: AppSizes.loaderStrokeWidth,
                ),
              ),
            ),
          );
        }
        final movie = movies[index];
        return MovieCard(movie: movie, onTap: () => onMovieTap(movie));
      },
    );
  }
}
