import 'package:flutter/material.dart';
import '../models/movie_model.dart';

// Halaman detail film, menerima data movie via constructor
class MovieDetailPage extends StatelessWidget {
  final MovieModel movie;

  const MovieDetailPage({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(movie.title),
        // Tombol back (otomatis ada, tapi bisa juga manual: Navigator.pop)
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Poster film full-width
            Image.network(
              movie.imgUrl,
              width: double.infinity,
              height: 300,
              fit: BoxFit.cover,
              errorBuilder: (ctx, err, stack) => Container(
                width: double.infinity,
                height: 300,
                color: Colors.grey[300],
                child: const Icon(Icons.broken_image, size: 64),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Judul film
                  Text(
                    movie.title,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),

                  // Info: tahun, genre, rating
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      Chip(label: Text('📅 ${movie.year}')),
                      Chip(label: Text('🎭 ${movie.genre}')),
                      Chip(label: Text('⭐ ${movie.rating}/10')),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Sutradara
                  _buildInfoSection('Director', movie.director),

                  // Pemeran
                  _buildInfoSection('Cast', movie.casts.join(', ')),

                  // Sinopsis
                  _buildInfoSection('Synopsis', movie.synopsis),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper untuk membuat section info (judul + isi)
  Widget _buildInfoSection(String title, String content) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(content, style: const TextStyle(fontSize: 14)),
        ],
      ),
    );
  }
}
