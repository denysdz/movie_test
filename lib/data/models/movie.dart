class Movie {
  final String id;
  final String title;
  final String overview;
  final String posterUrl;
  final int year;

  const Movie({
    required this.id,
    required this.title,
    required this.overview,
    required this.posterUrl,
    required this.year,
  });

  factory Movie.fromMap(Map<String, dynamic> map) {
    final dynamic idRaw = map['id'] ?? map['movie_id'];
    final dynamic titleRaw = map['title'] ?? map['name'] ?? map['original_title'] ?? map['title_english'];
    final dynamic overviewRaw = map['overview'] ?? map['description'] ?? map['opening_crawl'];
    final dynamic posterRaw = map['poster_url'] ?? map['image'] ?? map['poster'] ?? map['poster_path'];
    final dynamic yearRaw = map['release_year'] ?? map['year'] ?? map['release_date'] ?? map['release_date_utc'];

    int parseYear(dynamic raw) {
      if (raw == null) return 0;
      if (raw is num) return raw.toInt();
      final String s = raw.toString();
      final RegExpMatch? m = RegExp(r'^(\d{4})').firstMatch(s);
      return m != null ? int.parse(m.group(1)!) : 0;
    }

    String posterUrlFrom(dynamic raw) {
      if (raw == null) return '';
      final String s = raw.toString();
      if (s.startsWith('http')) return s;
      if (s.isEmpty) return '';
      // TMDB style relative path
      return 'https://image.tmdb.org/t/p/w500$s';
    }

    return Movie(
      id: (idRaw ?? '').toString(),
      title: (titleRaw ?? '').toString(),
      overview: (overviewRaw ?? '').toString(),
      posterUrl: posterUrlFrom(posterRaw),
      year: parseYear(yearRaw),
    );
  }
}


