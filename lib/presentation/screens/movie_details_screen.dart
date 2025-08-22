import 'package:flutter/material.dart';
import 'package:movie_test/data/models/movie.dart';
import 'package:movie_test/state/movies_state.dart';

class MovieDetailsScreen extends StatelessWidget {
  final MoviesState state;
  final Movie movie;
  const MovieDetailsScreen({super.key, required this.state, required this.movie});

  @override
  Widget build(BuildContext context) {
    final bool isFav = state.isFavorite(movie.id);
    return Scaffold(
      appBar: AppBar(title: Text(movie.title)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => state.toggleFavorite(movie.id),
        icon: Icon(isFav ? Icons.star : Icons.star_border),
        label: Text(isFav ? 'Remove favorite' : 'Add favorite'),
      ),
      body: ListView(
        children: [
          AspectRatio(
            aspectRatio: 16/9,
            child: Image.network(
              movie.posterUrl,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                color: Colors.grey.shade300,
                child: const Icon(Icons.broken_image),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(movie.title, style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 8),
                Text('Year: ${movie.year}'),
                const SizedBox(height: 12),
                Text(movie.overview),
              ],
            ),
          ),
        ],
      ),
    );
  }
}


