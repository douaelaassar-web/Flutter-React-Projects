
// Importer la bibliothèque Material de Flutter.
import 'package:flutter/material.dart';

// Fonction principale : point de départ de l'application.
void main() {
  // Lancer l'application Flutter.
  runApp(const FilmUniqueApp());
}

// Classe principale de l'application.
class FilmUniqueApp extends StatelessWidget {

  // Constructeur de la classe.
  const FilmUniqueApp({super.key});

  // Construire l'interface de l'application.
  @override
  Widget build(BuildContext context) {

    // MaterialApp représente l'application entière.
    return MaterialApp(

      // Définir le nom de l'application.
      title: 'Mon film',

      // Masquer l'étiquette DEBUG.
      debugShowCheckedModeBanner: false,

      // Définir le thème de l'application.
      theme: ThemeData(

        // Choisir un thème sombre.
        brightness: Brightness.dark,

        // Définir la couleur principale de l'application.
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
      ),

      // Afficher la page principale.
      home: const FilmHomePage(),
    );
  }
}

// Classe de la page qui présente un seul film.
class FilmHomePage extends StatelessWidget {

  // Constructeur de la page.
  const FilmHomePage({super.key});

  // Construire le contenu de la page.
  @override
  Widget build(BuildContext context) {

    // Scaffold définit la structure générale de la page.
    return Scaffold(

      // Définir la couleur de l'arrière-plan.
      backgroundColor: const Color(0xFF121212),

      // Créer la barre supérieure.
      appBar: AppBar(

        // Afficher le titre de la page.
        title: const Text('Découvrir un film'),

        // Centrer le titre.
        centerTitle: true,
      ),

      // Centrer le contenu de la page.
      body: Center(

        // Permettre le défilement vertical si nécessaire.
        child: SingleChildScrollView(

          // Ajouter un espace autour du contenu.
          padding: const EdgeInsets.all(16),

          // Créer une carte pour présenter le film.
          child: Card(

            // Arrondir les coins de la carte.
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),

            // Découper le contenu selon les coins de la carte.
            clipBehavior: Clip.antiAlias,

            // Organiser les éléments verticalement.
            child: Column(

              // Aligner les éléments à gauche.
              crossAxisAlignment: CrossAxisAlignment.start,

              // Contenir les éléments de la carte.
              children: [

                // Afficher l'affiche de John Wick depuis Internet.
                Image.network(

                  // Adresse Internet de l'affiche.
                  'https://image.tmdb.org/t/p/w500/fZPSd91yGE9fCcCe6OoQr6E3Bev.jpg',

                  // Utiliser toute la largeur disponible.
                  width: double.infinity,

                  // Définir la hauteur de l'affiche.
                  height: 550,

                  // Afficher toute l'affiche sans la couper.
                  fit: BoxFit.contain,

                  // Gérer le chargement de l'image.
                  loadingBuilder: (context, child, loadingProgress) {

                    // Vérifier si l'image est chargée.
                    if (loadingProgress == null) {

                      // Afficher l'image.
                      return child;
                    }

                    // Afficher un indicateur pendant le chargement.
                    return const SizedBox(
                      height: 550,
                      child: Center(
                        child: CircularProgressIndicator(),
                      ),
                    );
                  },

                  // Gérer les erreurs de chargement.
                  errorBuilder: (context, error, stackTrace) {

                    // Afficher une icône si l'image ne fonctionne pas.
                    return const SizedBox(
                      height: 550,
                      child: Center(
                        child: Icon(
                          Icons.movie,
                          size: 80,
                        ),
                      ),
                    );
                  },
                ),

                // Ajouter un espace intérieur aux informations.
                Padding(
                  padding: const EdgeInsets.all(16),

                  // Organiser les informations verticalement.
                  child: Column(

                    // Aligner les textes à gauche.
                    crossAxisAlignment: CrossAxisAlignment.start,

                    // Contenir les informations du film.
                    children: [

                      // Afficher le titre du film.
                      const Text(
                        'John Wick',

                        // Définir le style du titre.
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      // Ajouter un espace vertical.
                      const SizedBox(height: 8),

                      // Afficher l'année et la catégorie.
                      const Text(
                        '2014 • Action / Thriller',

                        // Définir le style du texte.
                        style: TextStyle(
                          color: Colors.deepPurpleAccent,
                          fontSize: 14,
                        ),
                      ),

                      // Ajouter un espace vertical.
                      const SizedBox(height: 12),

                      // Afficher la description du film.
                      const Text(
                        'John Wick est un ancien tueur à gages '
                            'qui reprend sa vie d’action après un événement '
                            'qui bouleverse son quotidien.',

                        // Définir le style de la description.
                        style: TextStyle(
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
