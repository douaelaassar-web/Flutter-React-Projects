// Importer la bibliothèque principale de Flutter.
import 'package:flutter/material.dart';

// Importer la page de connexion.
import 'pages/login_page.dart';

// Fonction principale exécutée au démarrage.
void main() {
  // Lancer notre application CineFlix.
  runApp(const CineFlixApp());
}

// Déclarer le widget principal de l'application.
// StatelessWidget signifie que ce widget ne possède pas d'état modifiable.
class CineFlixApp extends StatelessWidget {
  // Constructeur de la classe.
  const CineFlixApp({super.key});

  // Méthode qui construit l'interface graphique.
  @override
  Widget build(BuildContext context) {
    // Retourner le widget MaterialApp.
    return MaterialApp(
      // Supprimer la bannière DEBUG.
      debugShowCheckedModeBanner: false,

      // Définir le nom de l'application.
      title: 'CineFlix',

      // Définir le thème général de l'application.
      theme: ThemeData(
        // Activer Material Design 3.
        useMaterial3: true,

        // Activer le mode sombre.
        brightness: Brightness.dark,

        // Définir la couleur de fond des pages.
        scaffoldBackgroundColor: const Color(0xFF080B14),

        // Définir la palette de couleurs.
        colorScheme: ColorScheme.fromSeed(
          // Choisir le violet comme couleur principale.
          seedColor: const Color(0xFF8B5CF6),

          // Utiliser le mode sombre.
          brightness: Brightness.dark,
        ),
      ),

      // Afficher la page de connexion au démarrage.
      home: const LoginPage(),
    );
  }
}