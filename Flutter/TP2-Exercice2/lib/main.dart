
import 'package:flutter/material.dart';

void main() {
  runApp(const FilmApp());
}

class FilmApp extends StatelessWidget {
  const FilmApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'TP2 Exercice 1',
      theme: ThemeData.dark(),
      home: const FilmPage(),
    );
  }
}

class FilmPage extends StatelessWidget {
  const FilmPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mon film'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Card(
          color: const Color(0xFF252536),
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              children: [
                // Affiche de The Gorge.
                Image.network(
                  'https://image.tmdb.org/t/p/w500/7iMBZzVZtG0oBug4TfqDb9ZxAOa.jpg',
                  width: double.infinity,
                  height: 450,
                  fit: BoxFit.contain,

                  // Afficher le chargement.
                  loadingBuilder: (context, child, progress) {
                    if (progress == null) return child;

                    return const SizedBox(
                      height: 450,
                      child: Center(
                        child: CircularProgressIndicator(),
                      ),
                    );
                  },

                  // Afficher un message en cas d'erreur.
                  errorBuilder: (context, error, stackTrace) {
                    return const SizedBox(
                      height: 450,
                      child: Center(
                        child: Text('Impossible de charger l’affiche'),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 15),

                const Text(
                  'The Gorge',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                const Text('2025 • Science-fiction / Thriller'),

                const SizedBox(height: 12),

                const Text(
                  'Deux agents surveillent les côtés opposés '
                      'd’un mystérieux gouffre.',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
