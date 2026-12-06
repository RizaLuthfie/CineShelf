import 'package:flutter/material.dart';

import '../constants/app_sizes.dart';
import '../constants/app_strings.dart';
import '../models/movie.dart';
import '../routes/app_routes.dart';
import '../services/watchlist_service.dart';
import '../widgets/error_view.dart';
import '../widgets/watchlist_empty_view.dart';
import '../widgets/watchlist_item.dart';

class WatchlistScreen extends StatefulWidget {
  const WatchlistScreen({super.key});

  @override
  State<WatchlistScreen> createState() => _WatchlistScreenState();
}

class _WatchlistScreenState extends State<WatchlistScreen> {
  final WatchlistService _watchlistService = WatchlistService.instance;
  List<Movie> _movies = [];
  bool _isLoading = true;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    _loadWatchlist();
  }

  Future<void> _loadWatchlist() async {
    try {
      final movies = await _watchlistService.getWatchlist();
      if (!mounted) return;
      setState(() {
        _movies = movies;
        _isLoading = false;
        _hasError = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _hasError = true;
      });
    }
  }

  void _retry() {
    setState(() {
      _isLoading = true;
      _hasError = false;
    });
    _loadWatchlist();
  }

  Movie _withWatched(Movie movie, bool watched) {
    return Movie(
      id: movie.id,
      title: movie.title,
      year: movie.year,
      rating: movie.rating,
      posterUrl: movie.posterUrl,
      overview: movie.overview,
      genres: movie.genres,
      watched: watched,
    );
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _toggleWatched(Movie movie) async {
    final index = _movies.indexWhere((item) => item.id == movie.id);
    if (index == -1) return;
    final updated = _withWatched(movie, !movie.watched);
    setState(() {
      _movies[index] = updated;
    });
    try {
      await _watchlistService.setWatched(movie.id, updated.watched);
    } catch (_) {
      if (!mounted) return;
      setState(() {
        final currentIndex = _movies.indexWhere((item) => item.id == movie.id);
        if (currentIndex != -1) {
          _movies[currentIndex] = movie;
        }
      });
      _showMessage(AppStrings.watchlistUpdateFailed);
    }
  }

  Future<void> _removeFromWatchlist(Movie movie) async {
    final index = _movies.indexWhere((item) => item.id == movie.id);
    if (index == -1) return;
    setState(() {
      _movies.removeAt(index);
    });
    try {
      await _watchlistService.remove(movie.id);
      if (!mounted) return;
      _showMessage(AppStrings.removedFromWatchlist(movie.title));
    } catch (_) {
      if (!mounted) return;
      setState(() {
        final position = index > _movies.length ? _movies.length : index;
        _movies.insert(position, movie);
      });
      _showMessage(AppStrings.watchlistUpdateFailed);
    }
  }

  Future<void> _openDetail(Movie movie) async {
    await Navigator.pushNamed(context, AppRoutes.detail, arguments: movie.id);
    if (!mounted) return;
    try {
      final movies = await _watchlistService.getWatchlist();
      if (!mounted) return;
      setState(() {
        _movies = movies;
      });
    } catch (_) {
      if (!mounted) return;
      _showMessage(AppStrings.watchlistUpdateFailed);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_hasError) {
      return ErrorView(
        message: AppStrings.watchlistLoadFailed,
        onRetry: _retry,
      );
    }
    if (_movies.isEmpty) {
      return const WatchlistEmptyView();
    }
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.spacingXl),
      itemCount: _movies.length,
      itemBuilder: (context, index) {
        final movie = _movies[index];
        return WatchlistItem(
          key: ValueKey(movie.id),
          movie: movie,
          onTap: () => _openDetail(movie),
          onToggleWatched: () => _toggleWatched(movie),
          onRemove: () => _removeFromWatchlist(movie),
        );
      },
    );
  }
}
