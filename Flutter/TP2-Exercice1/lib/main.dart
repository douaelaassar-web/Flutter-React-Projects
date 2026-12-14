
import 'package:flutter/material.dart';

// Fonction principale.
void main() {
  runApp(const GalerieApp());
}

// Classe représentant un film.
class Movie {
  final String title;
  final String year;
  final String category;
  final String image;

  const Movie({
    required this.title,
    required this.year,
    required this.category,
    required this.image,
  });
}

// Application principale.
class GalerieApp extends StatelessWidget {
  const GalerieApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TP2 Exercice 2',
      theme: ThemeData.dark(),
      home: const GaleriePage(),
    );
  }
}

// Page contenant la galerie.
class GaleriePage extends StatelessWidget {
  const GaleriePage({super.key});

  // Liste des films.
  static const List<Movie> movies = [
    Movie(
      title: 'The Gorge',
      year: '2025',
      category: 'Science-fiction',
      image:
      'https://image.tmdb.org/t/p/w500/7iMBZzVZtG0oBug4TfqDb9ZxAOa.jpg',
    ),

    Movie(
      title: 'Titanic',
      year: '1997',
      category: 'Romance',
      image:
      'https://image.tmdb.org/t/p/w500/9xjZS2rlVxm8SFx8kPC3aIGCOYQ.jpg',
    ),

    Movie(
      title: 'Inception',
      year: '2010',
      category: 'Science-fiction',
      image:
      'https://image.tmdb.org/t/p/w500/oYuLEt3zVCKq57qu2F8dT7NIa6f.jpg',
    ),

    Movie(
      title: 'The Dark Knight',
      year: '2008',
      category: 'Action',
      image:
      'https://image.tmdb.org/t/p/w500/qJ2tW6WMUDux911r6m7haRef0WH.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Galerie de films'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),

      // Ajouter un espace autour de la grille.
      body: Padding(
        padding: const EdgeInsets.all(12),

        // Construire automatiquement les cartes.
        child: GridView.builder(
          gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.62,
          ),

          // Nombre de films.
          itemCount: movies.length,

          // Construire chaque carte.
          itemBuilder: (context, index) {
            final movie = movies[index];

            return Card(
              color: const Color(0xFF252536),
              clipBehavior: Clip.antiAlias,

              child: Column(
                children: [
                  // Affiche du film.
                  Expanded(
                    child: SizedBox(
                      width: double.infinity,
                      child: Image.network(
                        movie.image,
                        fit: BoxFit.contain,

                        // Afficher le chargement.
                        loadingBuilder: (context, child, progress) {
                          if (progress == null) return child;

                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        },

                        // Afficher une icône en cas d'erreur.
                        errorBuilder: (context, error, stackTrace) {
                          return const Center(
                            child: Icon(
                              Icons.image_not_supported,
                              size: 40,
                            ),
                          );
                        },
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Titre du film.
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: Text(
                      movie.title,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                  ),

                  // Année et catégorie.
                  Padding(
                    padding: const EdgeInsets.all(6),
                    child: Text(
                      '${movie.year} • ${movie.category}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 11),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
