import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../widgets/stat_chip.dart';

class Exercise3Layout extends StatelessWidget {
  const Exercise3Layout({super.key});

  static const List<Movie> movies = [
    Movie(title: 'Avatar', description: 'Sample description'),
    Movie(title: 'Inception', description: 'Sample description'),
    Movie(title: 'Interstellar', description: 'Sample description'),
    Movie(title: 'Joker', description: 'Sample description'),
    Movie(title: 'The Dark Knight', description: 'Sample description'),
    Movie(title: 'Dune', description: 'Sample description'),
    Movie(title: 'Oppenheimer', description: 'Sample description'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercise 3 – Layout'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Now Playing',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: const [
                StatChip(label: 'Movies', count: 7),
                SizedBox(width: 12),
                StatChip(label: 'Genre', count: 4),
                SizedBox(width: 12),
                StatChip(label: 'Rating', count: 8),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: movies.length,
              itemBuilder: (_, i) => Card(
                child: ListTile(
                  leading: CircleAvatar(
                    child: Text(movies[i].title[0]),
                  ),
                  title: Text(movies[i].title),
                  subtitle: Text(movies[i].description),
                  trailing: const Icon(Icons.chevron_right),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}