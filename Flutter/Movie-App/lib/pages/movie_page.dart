
import 'dart:convert'; // Convertir les réponses JSON en données Dart.
import 'package:flutter/material.dart'; // Widgets Flutter.
import 'package:http/http.dart' as http; // Envoyer des requêtes Internet.

// Page qui affiche les films récupérés depuis TMDB.
class MoviePage extends StatefulWidget {
  const MoviePage({super.key});

  @override
  State<MoviePage> createState() => _MoviePageState();
}

// État de la page des films.
class _MoviePageState extends State<MoviePage> {
  // Adresse principale de l'API TMDB.
  static const String baseUrl = 'https://api.themoviedb.org/3';

  // Clé API présente dans le PDF du cours.
  static const String apiKey = 'cd80b992d8716b5cfc96efe94c94a400';

  // Contrôleur du champ de recherche.
  final TextEditingController _searchController =
  TextEditingController();

  // Liste des films reçus depuis TMDB.
  List<dynamic> movies = [];

  // Numéro de la page actuelle de résultats.
  int currentPage = 1;

  // Texte recherché par l'utilisateur.
  String searchQuery = '';

  // Indique si les films sont en cours de chargement.
  bool isLoading = true;

  // Indique si une page supplémentaire est en cours de chargement.
  bool isLoadingMore = false;

  // Message d'erreur éventuel.
  String? errorMessage;

  // Charger les films populaires au démarrage.
  @override
  void initState() {
    super.initState();
    fetchMovies();
  }

  // Récupérer les films depuis TMDB.
  Future<void> fetchMovies({bool loadMore = false}) async {
    // Éviter plusieurs chargements simultanés.
    if (loadMore && isLoadingMore) return;

    // Préparer le numéro de page.
    final int pageToLoad = loadMore ? currentPage + 1 : 1;

    // Préparer l'adresse de la requête.
    final String endpoint = searchQuery.isEmpty
        ? '$baseUrl/movie/popular'
        : '$baseUrl/search/movie';

    // Construire les paramètres de la requête.
    final Uri url = Uri.parse(endpoint).replace(
      queryParameters: {
        'api_key': apiKey,
        'language': 'fr-FR',
        'page': pageToLoad.toString(),
        if (searchQuery.isNotEmpty) 'query': searchQuery,
      },
    );

    // Mettre à jour l'affichage avant le chargement.
    setState(() {
      errorMessage = null;

      if (loadMore) {
        isLoadingMore = true;
      } else {
        isLoading = true;
        currentPage = 1;
        movies = [];
      }
    });

    try {
      // Envoyer la requête à TMDB.
      final response = await http.get(url);

      // Vérifier si le serveur a répondu correctement.
      if (response.statusCode == 200) {
        // Convertir la réponse JSON.
        final data = jsonDecode(response.body);

        // Récupérer la liste des films.
        final List<dynamic> results = data['results'] ?? [];

        // Actualiser les données.
        if (!mounted) return;

        setState(() {
          if (loadMore) {
            movies.addAll(results);
          } else {
            movies = results;
          }

          currentPage = pageToLoad;
        });
      } else {
        throw Exception('Erreur serveur : ${response.statusCode}');
      }
    } catch (error) {
      // Afficher une erreur en cas de problème.
      if (!mounted) return;

      setState(() {
        errorMessage = 'Impossible de charger les films. Vérifie Internet et la clé API.';
      });
    } finally {
      // Terminer le chargement.
      if (mounted) {
        setState(() {
          isLoading = false;
          isLoadingMore = false;
        });
      }
    }
  }

  // Rechercher un film par son titre.
  void searchMovies(String value) {
    setState(() {
      searchQuery = value.trim();
    });

    fetchMovies();
  }

  // Revenir aux films populaires.
  void showPopularMovies() {
    _searchController.clear();

    setState(() {
      searchQuery = '';
    });

    fetchMovies();
  }

  // Libérer le contrôleur.
  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  // Construire l'interface de la page.
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Zone de recherche.
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            controller: _searchController,
            onSubmitted: searchMovies,
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              hintText: 'Rechercher un film...',
              hintStyle: const TextStyle(color: Colors.white54),
              prefixIcon: const Icon(Icons.search),
              suffixIcon: IconButton(
                icon: const Icon(Icons.clear),
                onPressed: showPopularMovies,
              ),
              filled: true,
              fillColor: const Color(0xFF171C2B),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
          ),
        ),

        // Titre de la liste.
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                searchQuery.isEmpty ? 'Films populaires' : 'Résultats',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton(
                onPressed: showPopularMovies,
                child: const Text('Populaires'),
              ),
            ],
          ),
        ),

        // Affichage des résultats.
        Expanded(
          child: isLoading
              ? const Center(child: CircularProgressIndicator())
              : errorMessage != null
              ? Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  errorMessage!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white),
                ),
                ElevatedButton(
                  onPressed: () => fetchMovies(),
                  child: const Text('Réessayer'),
                ),
              ],
            ),
          )
              : movies.isEmpty
              ? const Center(
            child: Text(
              'Aucun film trouvé.',
              style: TextStyle(color: Colors.white),
            ),
          )
              : ListView.builder(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
            ),
            itemCount: movies.length + 1,
            itemBuilder: (context, index) {
              // Dernier élément : bouton pour charger plus.
              if (index == movies.length) {
                return Padding(
                  padding: const EdgeInsets.all(16),
                  child: Center(
                    child: ElevatedButton(
                      onPressed: isLoadingMore
                          ? null
                          : () => fetchMovies(loadMore: true),
                      child: isLoadingMore
                          ? const CircularProgressIndicator()
                          : const Text('Charger plus de films'),
                    ),
                  ),
                );
              }

              // Récupérer le film actuel.
              final movie = movies[index];

              // Récupérer le chemin de l'affiche.
              final String? posterPath =
              movie['poster_path'];

              // Construire la carte du film.
              return Container(
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: const Color(0xFF151B2B),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    // Affiche du film.
                    ClipRRect(
                      borderRadius: const BorderRadius.horizontal(
                        left: Radius.circular(18),
                      ),
                      child: posterPath == null
                          ? Container(
                        width: 110,
                        height: 155,
                        color: const Color(0xFF292044),
                        child: const Icon(
                          Icons.movie,
                          color: Colors.white,
                          size: 40,
                        ),
                      )
                          : Image.network(
                        'https://image.tmdb.org/t/p/w500$posterPath',
                        width: 110,
                        height: 155,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            width: 110,
                            height: 155,
                            color: const Color(0xFF292044),
                            child: const Icon(
                              Icons.movie,
                              color: Colors.white,
                            ),
                          );
                        },
                      ),
                    ),

                    // Informations du film.
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [
                            Text(
                              movie['title'] ?? 'Sans titre',
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 17,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              (movie['release_date'] ?? '')
                                  .toString()
                                  .split('-')
                                  .first,
                              style: const TextStyle(
                                color: Color(0xFFA78BFA),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              movie['overview']?.toString().isNotEmpty == true
                                  ? movie['overview']
                                  : 'Aucune description disponible.',
                              maxLines: 4,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
