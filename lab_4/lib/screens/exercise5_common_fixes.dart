import 'package:flutter/material.dart';

class Exercise5CommonFixes extends StatelessWidget {
  const Exercise5CommonFixes({super.key});

  static const movies = ['Movie A', 'Movie B', 'Movie C', 'Movie D'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercise 5 – Common UI Fixes'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Correct ListView inside Column using Expanded',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(child: MovieList()),
        ],
      ),
    );
  }
}

class MovieList extends StatelessWidget {
  const MovieList({super.key});

  @override
  Widget build(BuildContext context) {
    final movies = ['Movie A', 'Movie B', 'Movie C', 'Movie D'];

    return ListView.builder(
      itemCount: movies.length,
      itemBuilder: (_, i) => ListTile(
        leading: const Icon(Icons.movie),
        title: Text(movies[i]),
      ),
    );
  }
}