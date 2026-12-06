import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';
import '../models/movie.dart';
import '../services/movie_service.dart';
import '../services/watchlist_service.dart';
import '../widgets/detail_cast_section.dart';
import '../widgets/detail_info.dart';
import '../widgets/detail_synopsis.dart';
import '../widgets/error_view.dart';
import '../widgets/watchlist_button.dart';

const Duration _snackBarDuration = Duration(seconds: 1);

class DetailScreen extends StatefulWidget {
  final int movieId;

  const DetailScreen({super.key, required this.movieId});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final MovieService _movieService = MovieService();
  final WatchlistService _watchlistService = WatchlistService.instance;

  late Future<Movie> _movieFuture;
  bool _isInWatchlist = false;
  bool _hasSyncedWatchlist = false;

  @override
  void initState() {
    super.initState();
    _movieFuture = _loadMovie();
    _loadWatchlistStatus();
  }

  Future<Movie> _loadMovie() async {
    final movie = await _movieService.getMovieDetail(widget.movieId);
    _syncWatchlist(movie);
    return movie;
  }

  Future<void> _syncWatchlist(Movie movie) async {
    if (_hasSyncedWatchlist) return;
    _hasSyncedWatchlist = true;
    try {
      final saved = await _watchlistService.isInWatchlist(movie.id);
      if (saved) {
        await _watchlistService.update(movie);
      }
    } catch (e) {
      return;
    }
  }

  Future<void> _loadWatchlistStatus() async {
    try {
      final status = await _watchlistService.isInWatchlist(widget.movieId);
      if (!mounted) return;
      setState(() {
        _isInWatchlist = status;
      });
    } catch (e) {
      if (!mounted) return;
      _showError();
    }
  }

  Future<void> _toggleWatchlist(Movie movie) async {
    try {
      if (_isInWatchlist) {
        await _watchlistService.remove(movie.id);
      } else {
        await _watchlistService.add(movie);
      }
      if (!mounted) return;
      setState(() {
        _isInWatchlist = !_isInWatchlist;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _isInWatchlist
                ? 'Ditambahkan ke daftar tonton'
                : 'Dihapus dari daftar tonton',
          ),
          duration: _snackBarDuration,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      _showError();
    }
  }

  void _showError() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Gagal memperbarui daftar tonton')),
    );
  }

  void _retry() {
    setState(() {
      _movieFuture = _loadMovie();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kNavy,
      appBar: AppBar(
        title: const Text(
          'Detail Film',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: FutureBuilder<Movie>(
        future: _movieFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError || !snapshot.hasData) {
            return _buildError();
          }
          return _buildContent(snapshot.data!);
        },
      ),
    );
  }

  Widget _buildContent(Movie movie) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSizes.spacingXl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DetailInfo(movie: movie),
          const SizedBox(height: AppSizes.spacingXl),
          DetailSynopsis(overview: movie.overview),
          if (movie.cast.isNotEmpty) ...[
            const SizedBox(height: AppSizes.spacingXl),
            DetailCastSection(cast: movie.cast),
          ],
          const SizedBox(height: AppSizes.spacingXxl),
          WatchlistButton(
            isInWatchlist: _isInWatchlist,
            onPressed: () => _toggleWatchlist(movie),
          ),
        ],
      ),
    );
  }

  Widget _buildError() {
    return ErrorView(message: 'Gagal memuat detail film', onRetry: _retry);
  }
}
