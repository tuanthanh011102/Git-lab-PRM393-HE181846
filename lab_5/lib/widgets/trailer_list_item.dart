// widgets/trailer_list_item.dart
// Widget hiển thị một trailer trong danh sách

import 'package:flutter/material.dart';
import '../models/movie.dart';

class TrailerListItem extends StatelessWidget {
  final Trailer trailer;

  const TrailerListItem({super.key, required this.trailer});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Colors.red[700],
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.play_arrow, color: Colors.white, size: 20),
      ),
      title: Text(
        trailer.title,
        style: const TextStyle(fontSize: 14),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 0),
      onTap: () {
        // Mở YouTube link nếu có package url_launcher
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Playing: ${trailer.title}')),
        );
      },
    );
  }
}