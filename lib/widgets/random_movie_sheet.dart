import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';
import '../models/movie.dart';
import 'poster_image.dart';

Future<int?> showRandomMovieSheet(
  BuildContext context,
  Future<Movie?> Function() loadMovie,
) {
  return showModalBottomSheet<int>(
    context: context,
    isScrollControlled: true,
    backgroundColor: kCard,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(AppSizes.radiusL),
      ),
    ),
    builder: (context) => RandomMovieSheet(loadMovie: loadMovie),
  );
}

class RandomMovieSheet extends StatefulWidget {
  final Future<Movie?> Function() loadMovie;

  const RandomMovieSheet({super.key, required this.loadMovie});

  @override
  State<RandomMovieSheet> createState() => _RandomMovieSheetState();
}

class _RandomMovieSheetState extends State<RandomMovieSheet> {
  Movie? _movie;
  bool _isLoading = true;
  String _error = '';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _isLoading = true;
      _error = '';
    });

    try {
      final movie = await widget.loadMovie();
      if (!mounted) return;
      setState(() {
        _movie = movie;
        _isLoading = false;
        if (movie == null) {
          _error = 'Film acak tidak ditemukan';
        }
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _movie = null;
        _isLoading = false;
        _error = 'Gagal memuat film acak';
      });
    }
  }

  void _openDetail() {
    Navigator.pop(context, _movie!.id);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.spacingXl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: AppSizes.sheetBodyHeight, child: _buildBody()),
            const SizedBox(height: AppSizes.spacingXl),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _isLoading ? null : _load,
                    child: const Text('Acak Lagi'),
                  ),
                ),
                const SizedBox(width: AppSizes.spacingL),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _isLoading || _movie == null
                        ? null
                        : _openDetail,
                    child: const Text('Lihat Detail'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error.isNotEmpty) {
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
            Text(_error, style: const TextStyle(color: kTextMuted)),
            const SizedBox(height: AppSizes.spacingL),
            ElevatedButton(onPressed: _load, child: const Text('Coba lagi')),
          ],
        ),
      );
    }
    final movie = _movie!;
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
                maxLines: 2,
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
                        color: movie.hasRating ? kTextPrimary : kTextMuted,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSizes.spacingL),
              Text(
                movie.overview.trim().isEmpty
                    ? 'Sinopsis belum tersedia.'
                    : movie.overview,
                maxLines: 4,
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
