import 'package:benin_market/models/movie_model.dart';
import 'package:benin_market/screens/movie_detail_screen.dart';
import 'package:material_ui/material_ui.dart';

class MovieSession extends StatelessWidget {
  const MovieSession({super.key, required this.title, required this.movies});

  final String title;
  final List<MovieModel> movies;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 250,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: movies.length,
            itemBuilder: (context, index) {
              final movie = movies[index];
              final posterUrl = movie.posterPath.isEmpty
                  ? null
                  : 'https://image.tmdb.org/t/p/w500${movie.posterPath}';

              return SizedBox(
                width: 145,
                child: InkWell(
                  borderRadius: BorderRadius.circular(8),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => MovieDetailScreen(movie: movie),
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: posterUrl == null
                                ? _posterPlaceholder()
                                : Image.network(
                                    posterUrl,
                                    width: 133,
                                    fit: BoxFit.cover,
                                    errorBuilder: (
                                      context,
                                      error,
                                      stackTrace,
                                    ) => _posterPlaceholder(),
                                  ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          movie.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _posterPlaceholder() {
    return Container(
      width: 133,
      color: Colors.grey.shade900,
      alignment: Alignment.center,
      child: const Icon(Icons.movie, color: Colors.white54, size: 40),
    );
  }
}
