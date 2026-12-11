import 'package:benin_market/models/movie_model.dart';
import 'package:benin_market/screens/movie_detail_screen.dart';
import 'package:benin_market/services/movies_service.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final MovieService movieService = MovieService();
  final List<MovieModel> filmsPopulaires = [];
  bool isLoadingMovies = true;
  String? movieLoadError;

  @override
  void initState() {
    super.initState();
    loadPopularMovies();
  }

  Future<void> loadPopularMovies() async {
    try {
      final movies = await movieService.getPopularMovies();
      if (!mounted) return;
      setState(() {
        isLoadingMovies = false;
        movieLoadError = null;
        filmsPopulaires
          ..clear()
          ..addAll(movies);
      });
    } catch (error) {
      debugPrint('Impossible de charger les films populaires : $error');
      if (!mounted) return;
      setState(() {
        isLoadingMovies = false;
        movieLoadError = 'Impossible de charger les films. Vérifie ta connexion et le token TMDB.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "N",
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Spacer(),
                    Icon(Icons.search, color: Colors.white, size: 30),
                    SizedBox(width: 20),
                    Icon(Icons.person, color: Colors.white, size: 30),
                  ],
                ),

                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 8.0,
                        horizontal: 16.0,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey[900],
                        borderRadius: BorderRadius.circular(8.0),
                        border: Border.all(color: Colors.grey[700]!),
                      ),
                      child: Text(
                        " Séries",
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                    SizedBox(width: 10),
                    Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 8.0,
                        horizontal: 16.0,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey[900],
                        borderRadius: BorderRadius.circular(8.0),
                        border: Border.all(color: Colors.grey[700]!),
                      ),
                      child: Text(
                        "Mangas",
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                    SizedBox(width: 10),
                    Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 8.0,
                        horizontal: 16.0,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey[900],
                        borderRadius: BorderRadius.circular(8.0),
                        border: Border.all(color: Colors.grey[700]!),
                      ),
                      child: Text(
                        "Basket",
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 20),
                Container(
                  width: double.infinity,
                  height: 450,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    image: DecorationImage(
                      image: AssetImage('assets/images/case.jpg'),
                      fit: BoxFit.cover,
                    ),
                  ),

                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Colors.black],
                      ),
                    ),
                    alignment: Alignment.bottomCenter,

                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Case Départ | Aventure | Drame",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 20),
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: () {
                                  debugPrint("Bouton de lecture appuyé");
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                ),
                                icon: Icon(
                                  Icons.play_arrow,
                                  color: Colors.black,
                                ),
                                label: Text(
                                  "Vissioner la série",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 5),
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: () {
                                  debugPrint("Bouton de liste appuyé");
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.grey,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                ),
                                icon: Icon(Icons.add, color: Colors.black),
                                label: Text(
                                  "Ma liste",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  'Films populaires',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                if (isLoadingMovies)
                  const Center(child: CircularProgressIndicator())
                else if (movieLoadError != null)
                  Text(
                    movieLoadError!,
                    style: const TextStyle(color: Colors.white70),
                  )
                else if (filmsPopulaires.isEmpty)
                  const Text(
                    'Aucun film populaire disponible.',
                    style: TextStyle(color: Colors.white70),
                  )
                else
                  SizedBox(
                    height: 250,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: filmsPopulaires.length,
                      itemBuilder: (context, index) {
                        final movie = filmsPopulaires[index];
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
                                  builder: (_) =>
                                      MovieDetailScreen(movie: movie),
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
                                  Text(
                                    '★ ${movie.voteAverage.toStringAsFixed(1)}',
                                    style: const TextStyle(color: Colors.amber),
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
            ),
          ),
        ),
      ),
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
