// Importer les widgets Flutter.
import 'package:flutter/material.dart';

// Importer la page principale.
import 'home_page.dart';

// Déclarer la page de connexion.
class LoginPage extends StatefulWidget {
  // Constructeur de la page.
  const LoginPage({super.key});

  // Créer l'état modifiable de cette page.
  @override
  State<LoginPage> createState() => _LoginPageState();
}

// Déclarer la classe qui contient l'état de LoginPage.
class _LoginPageState extends State<LoginPage> {

  // Contrôleur pour récupérer le texte saisi dans le champ email.
  final TextEditingController emailController = TextEditingController();

  // Contrôleur pour récupérer le mot de passe.
  final TextEditingController passwordController = TextEditingController();

  // Créer une clé pour vérifier le formulaire.
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // Libérer les ressources lorsque la page est détruite.
  @override
  void dispose() {
    // Libérer le contrôleur email.
    emailController.dispose();

    // Libérer le contrôleur mot de passe.
    passwordController.dispose();

    // Appeler la méthode dispose du parent.
    super.dispose();
  }

  // Construire l'interface graphique.
  @override
  Widget build(BuildContext context) {

    // Scaffold représente la structure générale de la page.
    return Scaffold(

      // Placer le contenu au centre de l'écran.
      body: Center(

        // Permettre le défilement si l'écran est petit.
        child: SingleChildScrollView(

          // Ajouter une marge intérieure.
          padding: const EdgeInsets.all(25),

          // Créer un formulaire.
          child: Form(

            // Associer le formulaire à sa clé.
            key: formKey,

            // Organiser les éléments verticalement.
            child: Column(

              // Centrer les éléments verticalement.
              mainAxisAlignment: MainAxisAlignment.center,

              // Liste des éléments de l'interface.
              children: [

                // Afficher une icône de cinéma.
                const Icon(
                  Icons.movie_creation,
                  size: 85,
                  color: Color(0xFF8B5CF6),
                ),

                // Ajouter un espace vertical.
                const SizedBox(height: 15),

                // Afficher le nom de l'application.
                const Text(
                  'CineFlix',
                  style: TextStyle(
                    fontSize: 35,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                // Ajouter un espace.
                const SizedBox(height: 35),

                // Champ de saisie de l'email.
                TextFormField(
                  // Associer le contrôleur au champ.
                  controller: emailController,

                  // Afficher un clavier adapté à l'email.
                  keyboardType: TextInputType.emailAddress,

                  // Personnaliser le champ.
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    prefixIcon: Icon(Icons.email),
                    border: OutlineInputBorder(),
                  ),

                  // Vérifier si le champ est vide.
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Entrez votre email';
                    }

                    // Accepter le champ s'il n'est pas vide.
                    return null;
                  },
                ),

                // Ajouter un espace.
                const SizedBox(height: 20),

                // Champ de saisie du mot de passe.
                TextFormField(
                  // Associer le contrôleur au champ.
                  controller: passwordController,

                  // Cacher les caractères du mot de passe.
                  obscureText: true,

                  // Personnaliser le champ.
                  decoration: const InputDecoration(
                    labelText: 'Mot de passe',
                    prefixIcon: Icon(Icons.lock),
                    border: OutlineInputBorder(),
                  ),

                  // Vérifier si le mot de passe est vide.
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Entrez votre mot de passe';
                    }

                    // Accepter le champ s'il n'est pas vide.
                    return null;
                  },
                ),

                // Ajouter un espace.
                const SizedBox(height: 25),

                // Définir un bouton occupant toute la largeur.
                SizedBox(
                  width: double.infinity,

                  // Créer le bouton de connexion.
                  child: ElevatedButton(

                    // Définir l'action du bouton.
                    onPressed: () {

                      // Vérifier que les champs sont valides.
                      if (formKey.currentState!.validate()) {

                        // Ouvrir la page principale et remplacer la connexion.
                        Navigator.pushReplacement(
                          context,

                          // Créer la nouvelle page.
                          MaterialPageRoute(
                            builder: (context) => const HomePage(),
                          ),
                        );
                      }
                    },

                    // Texte affiché dans le bouton.
                    child: const Text('Se connecter'),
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