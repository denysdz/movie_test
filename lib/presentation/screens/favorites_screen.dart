import 'package:flutter/material.dart';
import 'package:movie_test/data/models/movie.dart';
import 'package:movie_test/presentation/widgets/movie_tile.dart';
import 'package:movie_test/state/movies_state.dart';
import 'package:movie_test/presentation/screens/movie_details_screen.dart';

class FavoritesScreen extends StatelessWidget {
  final MoviesState state;
  const FavoritesScreen({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final List<Movie> favs = state.favorites;
    if (favs.isEmpty) {
      return const Center(child: Text('No favorites yet'));
    }
    return ListView.separated(
      padding: const EdgeInsets.all(12),
      itemBuilder: (context, index) {
        final Movie movie = favs[index];
        return MovieTile(
          movie: movie,
          isFavorite: true,
          onToggleFavorite: () => state.toggleFavorite(movie.id),
          onOpenDetails: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => MovieDetailsScreen(
                  state: state,
                  movie: movie,
                ),
              ),
            );
          },
        );
      },
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemCount: favs.length,
    );
  }
}


