import 'package:flutter/material.dart';

import '../constants/app_sizes.dart';
import '../models/genre.dart';
import 'genre_chip.dart';

class GenreChips extends StatelessWidget {
  final List<Genre> genres;
  final int? selectedGenreId;
  final ValueChanged<int> onSelected;

  const GenreChips({
    super.key,
    required this.genres,
    required this.selectedGenreId,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppSizes.genreRowHeight,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppSizes.spacingXl),
        itemCount: genres.length,
        itemBuilder: (context, index) {
          final genre = genres[index];
          return GenreChip(
            label: genre.name,
            selected: selectedGenreId == genre.id,
            onSelected: () => onSelected(genre.id),
          );
        },
      ),
    );
  }
}
