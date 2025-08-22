import 'package:flutter/material.dart';
import 'package:movie_test/data/models/movie.dart';
import 'package:movie_test/presentation/widgets/movie_tile.dart';
import 'package:movie_test/state/movies_state.dart';
import 'package:movie_test/presentation/screens/movie_details_screen.dart';

class MoviesListScreen extends StatelessWidget {
  final MoviesState state;
  const MoviesListScreen({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(12),
      itemBuilder: (context, index) {
        final Movie movie = state.movies[index];
        return MovieTile(
          movie: movie,
          isFavorite: state.isFavorite(movie.id),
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
      itemCount: state.movies.length,
    );
  }
}


