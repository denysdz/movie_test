class TmdbConfig {
  static const String hardcodedApiKey = '200d55aa73dd3b0d4d616c2ec4e5fee2';
  static const String hardcodedBearerToken = 'eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiIyMDBkNTVhYTczZGQzYjBkNGQ2MTZjMmVjNGU1ZmVlMiIsIm5iZiI6MTU1MDg2NzU4NS4zMDU5OTk4LCJzdWIiOiI1YzcwNWM4MTkyNTE0MTQ0ZTE4YjI5MTUiLCJzY29wZXMiOlsiYXBpX3JlYWQiXSwidmVyc2lvbiI6MX0.s3oBqEuM5YxmQsBYviQaQt-t4JYAXwrNVO8QsdZMW40';


  static const String apiKey = String.fromEnvironment(
    'TMDB_API_KEY',
    defaultValue: hardcodedApiKey,
  );

 
  static const String bearerToken = String.fromEnvironment(
    'TMDB_BEARER_TOKEN',
    defaultValue: hardcodedBearerToken,
  );
}


