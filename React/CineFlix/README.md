# CineFlix React

Projet pédagogique React basé sur les supports du cours.

## Fonctionnalités
- Page Login avec formulaire contrôlé (`useState`, `onChange`, `onSubmit`)
- Navigation avec `react-router-dom` (`BrowserRouter`, `Routes`, `Route`, `Navigate`, `Link`, `useParams`)
- Menu Drawer avec DaisyUI
- Todo List : ajouter, cocher et supprimer des tâches
- Movies : afficher, rechercher et filtrer les films
- Page détail dynamique pour chaque film
- `useEffect` pour mettre à jour le titre du document
- Méthodes Array : `map`, `filter`, `find` et opérateur spread `...`

## Installation

Installer Node.js LTS, puis ouvrir ce dossier dans VS Code et exécuter :

```bash
npm install
npm start
```

Le site s'ouvre normalement sur http://localhost:3000

## Dépendances et configuration DaisyUI

Le projet utilise Create React App comme dans le cours, React Router, Tailwind CSS 3.4.14 et DaisyUI.
Les fichiers `tailwind.config.js`, `postcss.config.js` et `src/index.css` contiennent la configuration étudiée dans le support.

## Connexion de démonstration

Saisir une adresse email valide et un mot de passe non vide. L'authentification est simulée côté client : ce projet ne contient pas de serveur ni de vraie base de données.
