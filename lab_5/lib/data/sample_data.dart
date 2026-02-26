// data/sample_data.dart
// Dữ liệu mẫu tĩnh — không gọi API

import '../models/movie.dart';

final List<Movie> sampleMovies = [
  Movie(
    id: 1,
    title: 'Dune: Part Two',
    posterUrl:
    'https://image.tmdb.org/t/p/w500/1pdfLvkbY9ohJlCjQH2CZjjYVvJ.jpg',
    overview:
    'Paul Atreides unites with Chani and the Fremen while seeking revenge against the conspirators who destroyed his family.',
    genres: ['Sci-Fi', 'Adventure', 'Drama'],
    rating: 8.6,
    trailers: [
      Trailer(title: 'Official Trailer #1', videoId: 'Way9Dexny3w'),
      Trailer(title: 'IMAX Sneak Peek', videoId: 'U2Qp5pL3ovA'),
    ],
  ),
  Movie(
    id: 2,
    title: 'Deadpool & Wolverine',
    posterUrl:
    'https://image.tmdb.org/t/p/w500/8cdWjvZQUExUUTzyp4t6EDMubfO.jpg',
    overview:
    'The multiverse gets messy when Wade Wilson teams up with Wolverine for a not-so-family-friendly mission.',
    genres: ['Action', 'Comedy'],
    rating: 8.3,
    trailers: [
      Trailer(title: 'Red Band Trailer', videoId: '73_1biulkYk'),
      Trailer(title: 'Behind the Scenes', videoId: 'WEQHMw5SAUQ'),
    ],
  ),
  Movie(
    id: 3,
    title: 'Inside Out 2',
    posterUrl:
    'https://image.tmdb.org/t/p/w500/vpnVM9B6NMmQpWeZvzLvDESb2QY.jpg',
    overview:
    'Riley enters adolescence and her Headquarters is suddenly turned upside down by a new and unruly set of emotions.',
    genres: ['Animation', 'Family', 'Comedy'],
    rating: 7.9,
    trailers: [
      Trailer(title: 'Official Trailer', videoId: 'LEjhY15eCx0'),
      Trailer(title: 'Teaser Trailer', videoId: 'eOzbCil-s2Y'),
    ],
  ),
];