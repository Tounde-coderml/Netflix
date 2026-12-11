import '../api/api_client.dart';
import '../models/movie_model.dart';

class MovieService {
  final ApiClient api = ApiClient();

  // Méthode commune pour récupérer une liste de films
  Future<List<MovieModel>> _getMovies(String endpoint) async {
    final response = await api.get(
      endpoint,
      queryParameters: {"language": "fr-FR"},
    );

    final List<dynamic> results = response.data["results"];

    List<MovieModel> movies = [];

    for (var item in results) {
      movies.add(MovieModel.fromMap(item));
    }

    return movies;
  }

  // Films populaires
  Future<List<MovieModel>> getPopularMovies() async {
    return await _getMovies("/movie/popular");
  }

  // Films à venir
  Future<List<MovieModel>> getUpcomingMovies() async {
    return await _getMovies("/movie/upcoming");
  }

  // Films les mieux notés
  Future<List<MovieModel>> getTopRatedMovies() async {
    return await _getMovies("/movie/top_rated");
  }

  // Films actuellement au cinéma
  Future<List<MovieModel>> getNowPlayingMovies() async {
    return await _getMovies("/movie/now_playing");
  }

  // Détails d'un film
  Future<MovieModel> getMovieDetails(int id) async {
    final response = await api.get(
      "/movie/$id",
      queryParameters: {"language": "fr-FR"},
    );

    return MovieModel.fromMap(response.data);
  }

  // Films similaires
  Future<List<MovieModel>> getSimilarMovies(int id) async {
    return await _getMovies("/movie/$id/similar");
  }

  /// Returns a YouTube trailer key for the movie, or null when TMDB has none.
  Future<String?> getMovieTrailer(int id) async {
    final response = await api.get(
      "/movie/$id/videos",
      queryParameters: {"language": "en-US"},
    );

    final results = (response.data["results"] as List<dynamic>)
        .whereType<Map<String, dynamic>>()
        .where(
          (video) =>
              video["site"] == "YouTube" &&
              (video["type"] == "Trailer" || video["type"] == "Teaser") &&
              (video["key"] as String?)?.isNotEmpty == true,
        )
        .toList();

    if (results.isEmpty) return null;

    final officialTrailer = results.where(
      (video) => video["type"] == "Trailer" && video["official"] == true,
    );
    final trailer = officialTrailer.isNotEmpty
        ? officialTrailer.first
        : results.firstWhere(
            (video) => video["type"] == "Trailer",
            orElse: () => results.first,
          );

    return trailer["key"] as String?;
  }
}
