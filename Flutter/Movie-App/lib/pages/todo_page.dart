// Importer les widgets Flutter.
import 'package:flutter/material.dart';

// Déclarer la page Todo List.
class TodoPage extends StatefulWidget {

  // Constructeur de la page.
  const TodoPage({super.key});

  // Créer l'état de la page.
  @override
  State<TodoPage> createState() => _TodoPageState();
}

// Classe qui gère les tâches.
class _TodoPageState extends State<TodoPage> {

  // Contrôleur du champ de saisie.
  final TextEditingController taskController = TextEditingController();

  // Créer une liste vide pour enregistrer les tâches.
  final List<String> tasks = [];

  // Déclarer la méthode qui ajoute une tâche.
  void addTask() {

    // Vérifier que le champ n'est pas vide.
    if (taskController.text.trim().isNotEmpty) {

      // Actualiser l'interface.
      setState(() {

        // Ajouter le texte dans la liste.
        tasks.add(taskController.text.trim());
      });

      // Vider le champ de saisie.
      taskController.clear();
    }
  }

  // Déclarer la méthode qui supprime une tâche.
  void deleteTask(int index) {

    // Actualiser l'interface.
    setState(() {

      // Supprimer la tâche à l'indice indiqué.
      tasks.removeAt(index);
    });
  }

  // Libérer le contrôleur à la destruction de la page.
  @override
  void dispose() {

    // Libérer le contrôleur.
    taskController.dispose();

    // Appeler la méthode du parent.
    super.dispose();
  }

  // Construire l'interface.
  @override
  Widget build(BuildContext context) {

    // Créer la structure de la page.
    return Scaffold(

      // Organiser les éléments verticalement.
      body: Column(
        children: [

          // Créer le champ de saisie.
          Padding(

            // Ajouter une marge intérieure.
            padding: const EdgeInsets.all(15),

            // Créer le champ de texte.
            child: TextField(

              // Associer le contrôleur.
              controller: taskController,

              // Personnaliser le champ.
              decoration: InputDecoration(

                // Afficher un texte indicatif.
                hintText: 'Écrire une tâche...',

                // Ajouter une bordure.
                border: const OutlineInputBorder(),

                // Ajouter le bouton d'ajout.
                suffixIcon: IconButton(

                  // Afficher l'icône plus.
                  icon: const Icon(Icons.add),

                  // Appeler la méthode d'ajout.
                  onPressed: addTask,
                ),
              ),

              // Ajouter la tâche lorsque l'utilisateur valide le clavier.
              onSubmitted: (value) => addTask(),
            ),
          ),

          // Afficher la liste des tâches.
          Expanded(

            // Vérifier si la liste est vide.
            child: tasks.isEmpty

            // Afficher un message si aucune tâche n'existe.
                ? const Center(
              child: Text('Aucune tâche pour le moment'),
            )

            // Sinon afficher les tâches.
                : ListView.builder(

              // Définir le nombre de tâches.
              itemCount: tasks.length,

              // Construire chaque tâche.
              itemBuilder: (context, index) {

                // Afficher une ligne.
                return ListTile(

                  // Ajouter une icône.
                  leading: const Icon(
                    Icons.check_circle_outline,
                    color: Colors.purple,
                  ),

                  // Afficher le texte de la tâche.
                  title: Text(tasks[index]),

                  // Ajouter le bouton de suppression.
                  trailing: IconButton(

                    // Afficher une icône de poubelle.
                    icon: const Icon(Icons.delete),

                    // Supprimer la tâche sélectionnée.
                    onPressed: () => deleteTask(index),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}