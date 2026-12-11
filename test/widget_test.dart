// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:benin_market/models/movie_model.dart';

void main() {
  test('MovieModel lit les noms de champs renvoyés par TMDB', () {
    final movie = MovieModel.fromMap({
      'id': 42,
      'title': 'Film test',
      'overview': 'Résumé',
      'poster_path': '/poster.jpg',
      'backdrop_path': '/backdrop.jpg',
      'release_date': '2026-01-01',
      'vote_average': 7.5,
      'vote_count': 12,
    });

    expect(movie.id, 42);
    expect(movie.posterPath, '/poster.jpg');
    expect(movie.voteAverage, 7.5);
  });
}
