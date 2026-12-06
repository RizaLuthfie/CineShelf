import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';
import '../models/movie.dart';
import '../services/movie_service.dart';
import '../services/watchlist_service.dart';
import '../widgets/cast_card.dart';
import '../widgets/poster_image.dart';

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
    final double posterWidth =
        MediaQuery.of(context).size.width * AppSizes.detailPosterWidthRatio;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSizes.spacingXl),
      child: Column(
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
          Row(
            children: [
              Icon(
                movie.hasRating ? Icons.star : Icons.star_border,
                color: movie.hasRating ? kOrange : kTextFaint,
                size: AppSizes.iconM,
              ),
              const SizedBox(width: AppSizes.spacingXs),
              Text(
                movie.hasRating
                    ? '${movie.ratingLabel} / 10'
                    : movie.ratingLabel,
                style: TextStyle(
                  color: movie.hasRating ? kTextPrimary : kTextMuted,
                ),
              ),
            ],
          ),
          if (movie.director.isNotEmpty) ...[
            const SizedBox(height: AppSizes.spacingM),
            Text(
              'Sutradara: ${movie.director}',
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
          const SizedBox(height: AppSizes.spacingXl),
          const Text(
            'Sinopsis',
            style: TextStyle(
              color: kTextPrimary,
              fontSize: AppSizes.fontSizeSubtitle,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: AppSizes.spacingS),
          Text(
            movie.overview.trim().isEmpty
                ? 'Sinopsis belum tersedia.'
                : movie.overview,
            style: const TextStyle(
              color: kTextSecondary,
              height: AppSizes.lineHeight,
            ),
          ),
          if (movie.cast.isNotEmpty) ...[
            const SizedBox(height: AppSizes.spacingXl),
            const Text(
              'Pemeran',
              style: TextStyle(
                color: kTextPrimary,
                fontSize: AppSizes.fontSizeSubtitle,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: AppSizes.spacingM),
            SizedBox(
              height: AppSizes.castListHeight,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: movie.cast.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(right: AppSizes.spacingM),
                    child: CastCard(member: movie.cast[index]),
                  );
                },
              ),
            ),
          ],
          const SizedBox(height: AppSizes.spacingXxl),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () => _toggleWatchlist(movie),
              icon: Icon(
                _isInWatchlist ? Icons.bookmark : Icons.bookmark_border,
              ),
              label: Text(
                _isInWatchlist
                    ? 'Hapus dari Daftar Tonton'
                    : 'Tambah ke Daftar Tonton',
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: _isInWatchlist ? kCard : kOrange,
                foregroundColor: kTextPrimary,
                side: _isInWatchlist ? const BorderSide(color: kOrange) : null,
                padding: const EdgeInsets.symmetric(
                  vertical: AppSizes.buttonPaddingVertical,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildError() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.error_outline,
            color: kOrange,
            size: AppSizes.iconXl,
          ),
          const SizedBox(height: AppSizes.spacingM),
          const Text(
            'Gagal memuat detail film',
            style: TextStyle(color: kTextMuted),
          ),
          const SizedBox(height: AppSizes.spacingL),
          ElevatedButton(onPressed: _retry, child: const Text('Coba lagi')),
        ],
      ),
    );
  }
}
