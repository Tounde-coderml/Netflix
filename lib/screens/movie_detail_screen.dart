import 'package:benin_market/models/movie_model.dart';
import 'package:benin_market/services/movies_service.dart';
import 'package:material_ui/material_ui.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class MovieDetailScreen extends StatefulWidget {
  const MovieDetailScreen({super.key, required this.movie});

  final MovieModel movie;

  @override
  State<MovieDetailScreen> createState() => _MovieDetailScreenState();
}

class _MovieDetailScreenState extends State<MovieDetailScreen> {
  final MovieService _movieService = MovieService();
  YoutubePlayerController? _playerController;
  bool _isLoadingTrailer = true;
  String? _trailerError;

  @override
  void initState() {
    super.initState();
    _loadTrailer();
  }

  Future<void> _loadTrailer() async {
    try {
      final videoId = await _movieService.getMovieTrailer(widget.movie.id);
      if (!mounted) return;

      if (videoId == null) {
        setState(() {
          _isLoadingTrailer = false;
        });
        return;
      }

      final controller = YoutubePlayerController.fromVideoId(
        videoId: videoId,
        autoPlay: true,
        params: const YoutubePlayerParams(
          showControls: true,
          showFullscreenButton: true,
        ),
      );

      setState(() {
        _playerController = controller;
        _isLoadingTrailer = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _isLoadingTrailer = false;
        _trailerError = 'La bande-annonce ne peut pas être chargée.';
      });
      debugPrint('Erreur de chargement de la bande-annonce : $error');
    }
  }

  @override
  void dispose() {
    _playerController?.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final movie = widget.movie;
    final year = movie.releaseDate.length >= 4
        ? movie.releaseDate.substring(0, 4)
        : 'Date inconnue';

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: Text(movie.title),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTrailer(),
              const SizedBox(height: 20),
              Text(
                movie.title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Text(year, style: const TextStyle(color: Colors.white70)),
                  const SizedBox(width: 12),
                  const Icon(Icons.star, color: Colors.amber, size: 18),
                  const SizedBox(width: 4),
                  Text(
                    movie.voteAverage.toStringAsFixed(1),
                    style: const TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'Bande-annonce',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                movie.overview.isEmpty
                    ? 'Aucun résumé disponible.'
                    : movie.overview,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTrailer() {
    final controller = _playerController;
    if (controller != null) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: YoutubePlayer(
          controller: controller,
          autoPlayWhenVisible: false,
          aspectRatio: 16 / 9,
        ),
      );
    }

    if (_isLoadingTrailer) {
      return const AspectRatio(
        aspectRatio: 16 / 9,
        child: Center(child: CircularProgressIndicator()),
      );
    }

    return AspectRatio(
      aspectRatio: 16 / 9,
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.grey.shade900,
          borderRadius: BorderRadius.circular(10),
        ),
        padding: const EdgeInsets.all(20),
        child: Text(
          _trailerError ?? 'Aucune bande-annonce disponible pour ce film.',
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.white70),
        ),
      ),
    );
  }
}
