// Importer les widgets Flutter.
import 'package:flutter/material.dart';

// Importer la page des films.
import 'movie_page.dart';

// Importer la page des tâches.
import 'todo_page.dart';

// Importer la page de connexion.
import 'login_page.dart';

// Déclarer la page principale.
class HomePage extends StatefulWidget {

  // Constructeur de la page.
  const HomePage({super.key});

  // Créer l'état de la page.
  @override
  State<HomePage> createState() => _HomePageState();
}

// Classe contenant l'état de HomePage.
class _HomePageState extends State<HomePage> {

  // Mémoriser l'indice de la page sélectionnée.
  // 0 correspond aux films et 1 correspond à Todo List.
  int selectedIndex = 0;

  // Créer la liste des pages.
  final List<Widget> pages = [

    // Première page : les films.
    const MoviePage(),

    // Deuxième page : la liste des tâches.
    const TodoPage(),
  ];

  // Créer la liste des titres.
  final List<String> titles = [
    'Nos Films',
    'Todo List',
  ];

  // Construire l'interface.
  @override
  Widget build(BuildContext context) {

    // Créer la structure de la page.
    return Scaffold(

      // Créer la barre supérieure.
      appBar: AppBar(

        // Afficher le titre correspondant à la page sélectionnée.
        title: Text(titles[selectedIndex]),

        // Définir la couleur de la barre.
        backgroundColor: const Color(0xFF151526),
      ),

      // Créer le menu latéral.
      drawer: Drawer(

        // Organiser les éléments du menu verticalement.
        child: ListView(
          children: [

            // Créer l'en-tête du menu.
            const DrawerHeader(

              // Définir la couleur de l'en-tête.
              decoration: BoxDecoration(
                color: Color(0xFF6D28D9),
              ),

              // Centrer le nom de l'application.
              child: Center(
                child: Text(
                  'CineFlix',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            // Créer l'option Films.
            ListTile(

              // Afficher une icône de film.
              leading: const Icon(Icons.movie),

              // Afficher le texte Films.
              title: const Text('Films'),

              // Définir l'action au clic.
              onTap: () {

                // Modifier la page sélectionnée.
                setState(() {
                  selectedIndex = 0;
                });

                // Fermer le menu.
                Navigator.pop(context);
              },
            ),

            // Créer l'option Todo List.
            ListTile(

              // Afficher une icône de tâches.
              leading: const Icon(Icons.check_circle),

              // Afficher le texte Todo List.
              title: const Text('Todo List'),

              // Définir l'action au clic.
              onTap: () {

                // Sélectionner la deuxième page.
                setState(() {
                  selectedIndex = 1;
                });

                // Fermer le menu.
                Navigator.pop(context);
              },
            ),

            // Créer l'option Déconnexion.
            ListTile(

              // Afficher une icône de déconnexion.
              leading: const Icon(Icons.logout),

              // Afficher le texte Déconnexion.
              title: const Text('Déconnexion'),

              // Définir l'action au clic.
              onTap: () {

                // Retourner à la page de connexion.
                Navigator.pushReplacement(
                  context,

                  // Construire une nouvelle page de connexion.
                  MaterialPageRoute(
                    builder: (context) => const LoginPage(),
                  ),
                );
              },
            ),
          ],
        ),
      ),

      // Afficher la page correspondant à l'indice sélectionné.
      body: pages[selectedIndex],
    );
  }
}