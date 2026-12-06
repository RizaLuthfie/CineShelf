import '../constants/app_strings.dart';
import '../constants/app_urls.dart';
import 'cast_member.dart';

class Movie {
  static const int maxCastCount = 10;

  final int id;
  final String title;
  final int year;
  final double rating;
  final String posterUrl;
  final String overview;
  final List<String> genres;
  final bool watched;
  final String director;
  final List<CastMember> cast;

  const Movie({
    required this.id,
    required this.title,
    required this.year,
    required this.rating,
    required this.posterUrl,
    required this.overview,
    required this.genres,
    this.watched = false,
    this.director = '',
    this.cast = const [],
  });

  String get yearLabel => year == 0 ? AppStrings.yearUnknown : '$year';

  bool get hasRating => rating > 0;

  String get ratingLabel => hasRating ? '$rating' : AppStrings.ratingEmpty;

  factory Movie.fromJson(Map<String, dynamic> json) {
    final String releaseDate = json['release_date'] ?? '';
    final String? posterPath = json['poster_path'];
    final List<dynamic> genreList = json['genres'] ?? [];
    final num voteAverage = json['vote_average'] ?? 0;
    final Map<String, dynamic> credits = json['credits'] ?? {};
    final List<dynamic> crewList = credits['crew'] ?? [];
    final List<dynamic> castList = credits['cast'] ?? [];
    final String title = json['title'] ?? '';
    final String originalTitle = json['original_title'] ?? '';
    final bool isIndonesian = json['original_language'] == 'id';

    return Movie(
      id: json['id'],
      title: isIndonesian && originalTitle.trim().isNotEmpty
          ? originalTitle
          : title,
      year: releaseDate.length >= 4
          ? int.tryParse(releaseDate.substring(0, 4)) ?? 0
          : 0,
      rating: double.parse(voteAverage.toStringAsFixed(1)),
      posterUrl: posterPath == null
          ? ''
          : '${AppUrls.posterBaseUrl}$posterPath',
      overview: json['overview'] ?? '',
      genres: genreList.map((genre) => genre['name'] as String).toList(),
      director: crewList
          .where((person) => person['job'] == 'Director')
          .map((person) => person['name'] as String)
          .join(', '),
      cast: castList
          .take(maxCastCount)
          .map((person) => CastMember.fromJson(person))
          .toList(),
    );
  }

  factory Movie.fromMap(Map<String, dynamic> map) {
    final String genreText = map['genres'] ?? '';

    return Movie(
      id: map['id'],
      title: map['title'] ?? '',
      year: map['year'] ?? 0,
      rating: (map['rating'] as num? ?? 0).toDouble(),
      posterUrl: map['poster_url'] ?? '',
      overview: map['overview'] ?? '',
      genres: genreText.isEmpty ? [] : genreText.split(','),
      watched: map['watched'] == 1,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'year': year,
      'rating': rating,
      'poster_url': posterUrl,
      'overview': overview,
      'genres': genres.join(','),
      'watched': watched ? 1 : 0,
    };
  }
}
