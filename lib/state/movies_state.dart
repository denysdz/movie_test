import 'package:flutter/foundation.dart';
import 'package:movie_test/data/models/movie.dart';
import 'package:movie_test/data/repositories/movies_repository.dart';

class MoviesState extends ChangeNotifier {
  final MoviesRepository repository;
  MoviesState({required this.repository});

  List<Movie> _allMovies = const [];
  final Set<String> _favoriteIds = <String>{};
  bool _isLoading = false;
  String? _error;

  List<Movie> get movies => _allMovies;
  List<Movie> get favorites =>
      _allMovies.where((m) => _favoriteIds.contains(m.id)).toList();
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool isFavorite(String id) => _favoriteIds.contains(id);

  Future<void> load() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      _allMovies = await repository.loadMovies();
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void toggleFavorite(String id) {
    if (_favoriteIds.contains(id)) {
      _favoriteIds.remove(id);
    } else {
      _favoriteIds.add(id);
    }
    notifyListeners();
  }
}


