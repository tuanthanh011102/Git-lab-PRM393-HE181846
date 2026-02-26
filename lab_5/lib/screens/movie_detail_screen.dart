// screens/movie_detail_screen.dart
// Màn hình chi tiết phim: Hero Banner, Genres, Overview, Actions, Trailers

import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../widgets/genre_chip.dart';
import '../widgets/trailer_list_item.dart';
import '../widgets/action_buttons_row.dart';

class MovieDetailScreen extends StatefulWidget {
  final Movie movie;

  const MovieDetailScreen({super.key, required this.movie});

  @override
  State<MovieDetailScreen> createState() => _MovieDetailScreenState();
}

class _MovieDetailScreenState extends State<MovieDetailScreen> {
  late bool _isFavorite;

  @override
  void initState() {
    super.initState();
    _isFavorite = widget.movie.isFavorite;
  }

  // Toggle trạng thái yêu thích
  void _toggleFavorite() {
    setState(() {
      _isFavorite = !_isFavorite;
      widget.movie.isFavorite = _isFavorite;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _isFavorite
              ? '${widget.movie.title} added to favorites!'
              : '${widget.movie.title} removed from favorites.',
        ),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  // Dialog đánh giá phim
  void _showRateDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Rate ${widget.movie.title}'),
        content: const Text('Rating feature coming soon!'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  // Chia sẻ phim
  void _shareMovie() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Sharing "${widget.movie.title}"...'),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final movie = widget.movie;

    return Scaffold(
      // AppBar trong suốt để Hero Banner hiển thị full
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          movie.title,
          style: const TextStyle(color: Colors.white),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Hero Banner với gradient overlay
            _HeroBanner(posterUrl: movie.posterUrl, title: movie.title),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 2. Rating badge
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 20),
                      const SizedBox(width: 4),
                      Text(
                        '${movie.rating} / 10',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // 3. Genres dạng chip
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    children: movie.genres
                        .map((g) => GenreChip(label: g))
                        .toList(),
                  ),
                  const SizedBox(height: 16),

                  // 4. Overview
                  const Text(
                    'Overview',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    movie.overview,
                    style: const TextStyle(fontSize: 14, height: 1.5),
                  ),
                  const SizedBox(height: 20),

                  // 5. Action buttons: Favorite / Rate / Share
                  ActionButtonsRow(
                    isFavorite: _isFavorite,
                    onFavoriteToggle: _toggleFavorite,
                    onRate: _showRateDialog,
                    onShare: _shareMovie,
                  ),

                  const Divider(height: 32),

                  // 6. Danh sách Trailers
                  const Text(
                    'Trailers',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  // Dùng ListView với shrinkWrap trong SingleChildScrollView
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: movie.trailers.length,
                    itemBuilder: (context, index) =>
                        TrailerListItem(trailer: movie.trailers[index]),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Widget Hero Banner riêng — Stack + Image.network + gradient
class _HeroBanner extends StatelessWidget {
  final String posterUrl;
  final String title;

  const _HeroBanner({required this.posterUrl, required this.title});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 280,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Ảnh poster
          Image.network(
            posterUrl,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              color: Colors.grey[800],
              child: const Icon(Icons.movie, size: 80, color: Colors.white54),
            ),
          ),
          // Gradient tối từ dưới lên
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black.withOpacity(0.8),
                ],
                stops: const [0.5, 1.0],
              ),
            ),
          ),
          // Tên phim ở góc dưới trái
          Positioned(
            bottom: 16,
            left: 16,
            right: 16,
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
                shadows: [Shadow(color: Colors.black54, blurRadius: 4)],
              ),
            ),
          ),
        ],
      ),
    );
  }
}