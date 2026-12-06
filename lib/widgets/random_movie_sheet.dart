import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';
import '../constants/app_strings.dart';
import '../models/movie.dart';
import 'error_view.dart';
import 'random_movie_actions.dart';
import 'random_movie_preview.dart';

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
          _error = AppStrings.randomMovieEmpty;
        }
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _movie = null;
        _isLoading = false;
        _error = AppStrings.randomMovieFailed;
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
            RandomMovieActions(
              onShuffle: _isLoading ? null : _load,
              onOpenDetail: _isLoading || _movie == null ? null : _openDetail,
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
      return ErrorView(message: _error, onRetry: _load);
    }
    return RandomMoviePreview(movie: _movie!);
  }
}
