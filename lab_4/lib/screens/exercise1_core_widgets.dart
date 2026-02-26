import 'package:flutter/material.dart';

class Exercise1CoreWidgets extends StatelessWidget {
  const Exercise1CoreWidgets({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exercise 1 – Core Widgets'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: const SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            HeadlineText(),
            SizedBox(height: 16),
            MovieIcon(),
            SizedBox(height: 16),
            NetworkImageWidget(),
            SizedBox(height: 16),
            MovieCard(),
          ],
        ),
      ),
    );
  }
}

class HeadlineText extends StatelessWidget {
  const HeadlineText({super.key});

  @override
  Widget build(BuildContext context) {
    return const Text(
      'Welcome to Flutter UI',
      style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
    );
  }
}

class MovieIcon extends StatelessWidget {
  const MovieIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return const Icon(Icons.movie_creation, size: 64, color: Colors.indigo);
  }
}

class NetworkImageWidget extends StatelessWidget {
  const NetworkImageWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.network(
        'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=600',
        height: 200,
        width: double.infinity,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, progress) {
          if (progress == null) return child;
          return const SizedBox(
            height: 200,
            child: Center(child: CircularProgressIndicator()),
          );
        },
        errorBuilder: (_, __, ___) => Container(
          height: 200,
          color: Colors.grey.shade300,
          child: const Icon(Icons.broken_image, size: 48),
        ),
      ),
    );
  }
}

class MovieCard extends StatelessWidget {
  const MovieCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: const ListTile(
        leading: Icon(Icons.star, color: Colors.amber),
        title: Text('Movie Item'),
        subtitle: Text('This is a sample ListTile inside a Card.'),
        trailing: Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}