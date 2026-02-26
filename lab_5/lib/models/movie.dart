// models/movie.dart
// Định nghĩa data model cho Movie và Trailer

class Trailer {
  final String title;
  final String videoId;

  const Trailer({
    required this.title,
    required this.videoId,
  });
}

class Movie {
  final int id;
  final String title;
  final String posterUrl;
  final String overview;
  final List<String> genres;
  final double rating;
  final List<Trailer> trailers;
  bool isFavorite;

  Movie({
    required this.id,
    required this.title,
    required this.posterUrl,
    required this.overview,
    required this.genres,
    required this.rating,
    required this.trailers,
    this.isFavorite = false,
  });
}