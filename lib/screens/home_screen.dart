import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_sizes.dart';
import '../constants/app_strings.dart';
import '../models/genre.dart';
import '../models/movie.dart';
import '../models/movie_category.dart';
import '../routes/app_routes.dart';
import '../services/movie_service.dart';
import '../widgets/category_chips.dart';
import '../widgets/error_view.dart';
import '../widgets/genre_chips.dart';
import '../widgets/movie_list.dart';
import '../widgets/movie_search_field.dart';
import '../widgets/now_playing_note.dart';
import '../widgets/random_movie_button.dart';
import '../widgets/random_movie_sheet.dart';

const Duration _searchDebounce = Duration(milliseconds: 500);
const Duration _scrollToTopDuration = Duration(milliseconds: 300);
const double _loadMoreThreshold = 200;
const int _randomPageCount = 10;

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final MovieService _movieService = MovieService();
  Timer? _debounce;
  String _lastText = '';

  List<Movie> _movies = [];
  int _page = 1;
  bool _isLoading = true;
  bool _isLoadingMore = false;
  bool _hasMore = true;
  bool _hasError = false;
  String _query = '';
  int _requestId = 0;

  List<Genre> _genres = [];
  MovieCategory _category = MovieCategory.popular;
  int? _selectedGenreId;

  final Random _random = Random();
  final Set<int> _shownRandomIds = {};

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);
    _scrollController.addListener(_onScroll);
    _loadGenres();
    _loadFirstPage();
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    final text = _searchController.text;
    if (text == _lastText) return;
    _lastText = text;
    _debounce?.cancel();

    final query = text.trim();
    if (query.isEmpty) {
      setState(() {});
      _changeQuery('');
      return;
    }

    setState(() {});
    _debounce = Timer(_searchDebounce, () {
      if (!mounted) return;
      _changeQuery(query);
    });
  }

  void _changeQuery(String query) {
    if (query == _query && _category == MovieCategory.popular) return;
    _query = query;
    _category = MovieCategory.popular;
    _selectedGenreId = null;
    _loadFirstPage();
  }

  void _selectChip(MovieCategory category, int? genreId) {
    FocusScope.of(context).unfocus();
    if (category == _category &&
        genreId == _selectedGenreId &&
        _searchController.text.isEmpty) {
      return;
    }
    _debounce?.cancel();
    _lastText = '';
    _searchController.clear();
    _query = '';
    _category = category;
    _selectedGenreId = genreId;
    _loadFirstPage();
  }

  void handleTabReselected() {
    if (_searchController.text.isNotEmpty) {
      FocusScope.of(context).unfocus();
      _searchController.clear();
      return;
    }
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        0,
        duration: _scrollToTopDuration,
        curve: Curves.easeOut,
      );
    }
  }

  void _retry() {
    if (_genres.isEmpty) {
      _loadGenres();
    }
    _loadFirstPage();
  }

  Future<void> _loadGenres() async {
    try {
      final genres = await _movieService.getGenres();
      if (!mounted) return;
      setState(() {
        _genres = genres;
      });
    } catch (e) {
      return;
    }
  }

  void _onScroll() {
    final position = _scrollController.position;
    if (position.pixels >= position.maxScrollExtent - _loadMoreThreshold) {
      _loadMore();
    }
  }

  Future<List<Movie>> _fetch(int page) {
    if (_query.isNotEmpty) {
      return _movieService.searchMovies(_query, page: page);
    }
    switch (_category) {
      case MovieCategory.topRated:
        return _movieService.getTopRatedMovies(page: page);
      case MovieCategory.nowPlaying:
        return _movieService.getNowPlayingMovies(page: page);
      case MovieCategory.genre:
        return _movieService.getMoviesByGenre(_selectedGenreId!, page: page);
      case MovieCategory.popular:
        return _movieService.getPopularMovies(page: page);
    }
  }

  void _addMovies(List<Movie> movies) {
    final ids = _movies.map((movie) => movie.id).toSet();
    for (final movie in movies) {
      if (ids.add(movie.id)) {
        _movies.add(movie);
      }
    }
  }

  Future<void> _loadFirstPage() async {
    _requestId++;
    final requestId = _requestId;
    if (_scrollController.hasClients) {
      _scrollController.jumpTo(0);
    }
    setState(() {
      _movies = [];
      _page = 1;
      _isLoading = true;
      _isLoadingMore = false;
      _hasMore = true;
      _hasError = false;
    });

    try {
      final movies = await _fetch(1);
      if (!mounted || requestId != _requestId) return;
      setState(() {
        _addMovies(movies);
        _hasMore = movies.isNotEmpty;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted || requestId != _requestId) return;
      setState(() {
        _hasError = true;
        _isLoading = false;
      });
    }
  }

  Future<void> _loadMore() async {
    if (_isLoading || _isLoadingMore || !_hasMore) return;
    final requestId = _requestId;
    setState(() {
      _isLoadingMore = true;
    });

    try {
      final movies = await _fetch(_page + 1);
      if (!mounted || requestId != _requestId) return;
      setState(() {
        _page++;
        _addMovies(movies);
        _hasMore = movies.isNotEmpty;
        _isLoadingMore = false;
      });
    } catch (e) {
      if (!mounted || requestId != _requestId) return;
      setState(() {
        _isLoadingMore = false;
      });
      _showMessage(AppStrings.loadMoreFailed);
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  Future<Movie?> _loadRandomMovie() async {
    final page = _random.nextInt(_randomPageCount) + 1;
    final movies = await _movieService.getReleasedMovies(page: page);
    if (movies.isEmpty) return null;
    final newMovies = movies
        .where((movie) => !_shownRandomIds.contains(movie.id))
        .toList();
    final choices = newMovies.isEmpty ? movies : newMovies;
    final movie = choices[_random.nextInt(choices.length)];
    _shownRandomIds.add(movie.id);
    return _movieService.getMovieDetail(movie.id);
  }

  Future<void> _openRandomMovie() async {
    FocusScope.of(context).unfocus();
    final movieId = await showRandomMovieSheet(context, _loadRandomMovie);
    if (!mounted || movieId == null) return;
    Navigator.pushNamed(context, AppRoutes.detail, arguments: movieId);
  }

  void _openDetail(Movie movie) {
    FocusScope.of(context).unfocus();
    Navigator.pushNamed(context, AppRoutes.detail, arguments: movie.id);
  }

  MovieCategory? get _shownCategory {
    if (_searchController.text.trim().isNotEmpty) return null;
    return _category;
  }

  @override
  Widget build(BuildContext context) {
    final shownCategory = _shownCategory;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSizes.spacingXl,
            AppSizes.spacingM,
            AppSizes.spacingM,
            AppSizes.spacingM,
          ),
          child: Row(
            children: [
              Expanded(child: MovieSearchField(controller: _searchController)),
              const SizedBox(width: AppSizes.spacingXs),
              RandomMovieButton(onTap: _openRandomMovie),
            ],
          ),
        ),
        CategoryChips(
          selected: shownCategory,
          onSelected: (category) => _selectChip(category, null),
        ),
        if (shownCategory == MovieCategory.nowPlaying) const NowPlayingNote(),
        if (_genres.isNotEmpty)
          GenreChips(
            genres: _genres,
            selectedGenreId: shownCategory == MovieCategory.genre
                ? _selectedGenreId
                : null,
            onSelected: (genreId) => _selectChip(MovieCategory.genre, genreId),
          ),
        Expanded(child: _buildContent()),
      ],
    );
  }

  Widget _buildContent() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_hasError) {
      return ErrorView(message: AppStrings.loadFailed, onRetry: _retry);
    }
    if (_movies.isEmpty) {
      return const Center(
        child: Text(
          AppStrings.moviesEmpty,
          style: TextStyle(color: kTextMuted),
        ),
      );
    }
    return MovieList(
      movies: _movies,
      controller: _scrollController,
      isLoadingMore: _isLoadingMore,
      onMovieTap: _openDetail,
    );
  }
}
