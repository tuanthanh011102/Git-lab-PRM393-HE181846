// screens/home_screen.dart
// Màn hình chính: hiển thị danh sách phim + search bar

import 'package:flutter/material.dart';
import '../data/sample_data.dart';
import '../models/movie.dart';
import '../widgets/movie_card.dart';
import 'movie_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Danh sách phim hiện tại (có thể lọc)
  List<Movie> _filteredMovies = sampleMovies;
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // Lọc phim theo tên
  void _onSearch(String query) {
    setState(() {
      _filteredMovies = sampleMovies
          .where((m) => m.title.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  // Điều hướng sang Movie Detail Screen
  void _navigateToDetail(Movie movie) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MovieDetailScreen(movie: movie),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Movies',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
        centerTitle: false,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Search bar (Optional Enhancement)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
            child: TextField(
              controller: _searchController,
              onChanged: _onSearch,
              decoration: InputDecoration(
                hintText: 'Search movies...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[200],
                contentPadding: const EdgeInsets.symmetric(vertical: 0),
              ),
            ),
          ),
          // Danh sách phim
          Expanded(
            child: _filteredMovies.isEmpty
                ? const Center(child: Text('No movies found.'))
                : ListView.builder(
              itemCount: _filteredMovies.length,
              itemBuilder: (context, index) {
                final movie = _filteredMovies[index];
                return MovieCard(
                  movie: movie,
                  onTap: () => _navigateToDetail(movie),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}