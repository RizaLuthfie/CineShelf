import 'package:flutter/material.dart';

import '../constants/app_sizes.dart';
import '../models/movie.dart';
import 'movie_card.dart';
import 'watchlist_actions.dart';

class WatchlistItem extends StatelessWidget {
  final Movie movie;
  final VoidCallback onTap;
  final VoidCallback onToggleWatched;
  final VoidCallback onRemove;

  const WatchlistItem({
    super.key,
    required this.movie,
    required this.onTap,
    required this.onToggleWatched,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: movie.watched ? AppSizes.watchedOpacity : 1,
      child: MovieCard(
        movie: movie,
        onTap: onTap,
        trailing: WatchlistActions(
          watched: movie.watched,
          onToggleWatched: onToggleWatched,
          onRemove: onRemove,
        ),
      ),
    );
  }
}
