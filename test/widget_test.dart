

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:movie_test/main.dart';
import 'package:movie_test/data/repositories/movies_repository.dart';
import 'package:movie_test/data/models/movie.dart';

void main() {
  testWidgets('Renders Movie Browser and loads list', (WidgetTester tester) async {
    // Use a local repo replacement for tests to avoid network flakiness
    final repo = _FakeMoviesRepository();
    await tester.pumpWidget(MovieApp(repository: repo));
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pumpAndSettle();

    expect(find.text('Movie Browser'), findsOneWidget);
    expect(find.byIcon(Icons.movie), findsOneWidget);
    expect(find.text('Inception'), findsWidgets);
  });
}

class _FakeMoviesRepository extends MoviesRepository {
  _FakeMoviesRepository(): super(baseUrl: '');
  @override
  Future<List<Movie>> loadMovies() async {
    return const [
      Movie(
        id: '1',
        title: 'Inception',
        overview: 'A thief who steals secrets via dream-sharing.',
        posterUrl: 'https://via.placeholder.com/300x450?text=Inception',
        year: 2010,
      ),
    ];
  }
}
