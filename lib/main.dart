import 'package:flutter/material.dart';
import 'package:movie_test/data/repositories/movies_repository.dart';
import 'package:movie_test/config/tmdb_config.dart';
import 'package:movie_test/presentation/screens/favorites_screen.dart';
import 'package:movie_test/presentation/screens/movies_list_screen.dart';
import 'package:movie_test/state/movies_state.dart';

void main() {
  runApp(MovieApp(
    repository: MoviesRepository(
      apiKey: TmdbConfig.apiKey,
      bearerToken: TmdbConfig.bearerToken,
    ),
  ));
}

class MovieApp extends StatefulWidget {
  final MoviesRepository repository;
  const MovieApp({super.key, required this.repository});

  @override
  State<MovieApp> createState() => _MovieAppState();
}

class _MovieAppState extends State<MovieApp> {
  late final MoviesState state;
  int _tabIndex = 0;

  @override
  void initState() {
    super.initState();
    state = MoviesState(repository: widget.repository)..load();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: state,
      builder: (context, _) {
        return MaterialApp(
          title: 'Movie Browser',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
            useMaterial3: true,
          ),
          home: Scaffold(
            appBar: AppBar(title: const Text('Movie Browser')),
            body: state.isLoading
                ? const Center(child: CircularProgressIndicator())
                : state.error != null
                    ? _ErrorView(
                        message: state.error!,
                        onRetry: () => state.load(),
                      )
                    : _tabIndex == 0
                        ? MoviesListScreen(state: state)
                        : FavoritesScreen(state: state),
            bottomNavigationBar: NavigationBar(
              selectedIndex: _tabIndex,
              destinations: const [
                NavigationDestination(icon: Icon(Icons.movie), label: 'Movies'),
                NavigationDestination(
                    icon: Icon(Icons.star), label: 'Favorites'),
              ],
              onDestinationSelected: (idx) => setState(() => _tabIndex = idx),
            ),
          ),
        );
      },
    );
  }
}

class _ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;
  const _ErrorView({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.wifi_off, size: 48),
            const SizedBox(height: 12),
            Text(
              message,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}

