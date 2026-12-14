# CINEFLIX REACT — COMMENTAIRES ET EXPLICATIONS

Le projet source complet est dans `src/`. Ce guide explique les fichiers et les instructions importantes en suivant les notions des trois supports du cours.

## 1. Démarrage

```bash
npm install
npm start
```

Ouvre ensuite `http://localhost:3000`.

## 2. Structure et rôle des fichiers

- `public/index.html` : page HTML de base. React s'affiche dans `<div id="root"></div>`.
- `src/index.js` : point d'entrée. `ReactDOM.createRoot(...)` récupère `root`, puis `root.render(<App />)` affiche le composant principal.
- `src/App.js` : composant principal, état de connexion et définition des routes.
- `src/components/Layout.js` : barre supérieure et Drawer de navigation.
- `src/components/ProtectedRoute.js` : empêche l'accès aux pages privées si personne n'est connecté.
- `src/pages/Login.js` : formulaire de connexion.
- `src/pages/Movies.js` : catalogue, recherche et filtre des films.
- `src/pages/MovieDetails.js` : détail du film identifié dans l'URL.
- `src/pages/Todo.js` : ajout, validation et suppression des tâches.
- `src/data/movies.js` : tableau contenant les informations des films.
- `src/index.css` : directives Tailwind et styles personnalisés.
- `tailwind.config.js` et `postcss.config.js` : configuration de Tailwind et DaisyUI.

## 3. Explication du code, instruction par instruction (principales instructions)

### A. `src/index.js`

```jsx
import React from "react";                 // Importe React pour utiliser JSX.
import ReactDOM from "react-dom/client";   // Importe l'outil qui relie React au DOM HTML.
import "./index.css";                      // Charge les styles globaux.
import App from "./App";                   // Importe le composant principal.
const root = ReactDOM.createRoot(document.getElementById("root")); // Sélectionne la div root.
root.render(                                // Demande à React d'afficher l'application.
  <React.StrictMode>                        // Active des vérifications utiles en développement.
    <App />                                 // Affiche le composant App.
  </React.StrictMode>
);
```

### B. `src/App.js`

```jsx
import React, { useState } from "react"; // useState mémorise l'utilisateur connecté.
import { BrowserRouter, Routes, Route, Navigate } from "react-router-dom"; // Outils de routage.
import Login from "./pages/Login"; // Importe la page Login.
import Movies from "./pages/Movies"; // Importe la page Movies.
import MovieDetails from "./pages/MovieDetails"; // Importe le détail d'un film.
import Todo from "./pages/Todo"; // Importe la Todo List.
import Layout from "./components/Layout"; // Importe le menu Drawer.
import ProtectedRoute from "./components/ProtectedRoute"; // Importe la protection des pages.

function PrivateLayout({ user, onLogout }) { // Reçoit les données parent par props.
  return <ProtectedRoute user={user}><Layout user={user} onLogout={onLogout} /></ProtectedRoute>;
  // Si user existe, Layout s'affiche ; sinon ProtectedRoute renvoie vers Login.
}

export default function App() { // Déclare le composant principal.
  const [user, setUser] = useState(null); // user démarre à null ; setUser le met à jour.
  return (
    <BrowserRouter> {/* Active la navigation par URL. */}
      <Routes> {/* Contient les différentes routes. */}
        <Route path="/login" element={user ? <Navigate to="/movies" replace /> : <Login onLogin={setUser} />} />
        {/* /login affiche Login ; si user existe déjà, redirection vers Movies. */}
        <Route element={<PrivateLayout user={user} onLogout={() => setUser(null)} />}>
          {/* Ces pages passent par le Layout protégé. */}
          <Route path="/" element={<Navigate to="/movies" replace />} /> {/* Accueil vers Movies. */}
          <Route path="/movies" element={<Movies />} /> {/* Catalogue des films. */}
          <Route path="/movie/:id" element={<MovieDetails />} /> {/* :id est un paramètre dynamique. */}
          <Route path="/todo" element={<Todo />} /> {/* Liste des tâches. */}
        </Route>
        <Route path="*" element={<Navigate to={user ? "/movies" : "/login"} replace />} />
        {/* Toute URL inconnue est redirigée. */}
      </Routes>
    </BrowserRouter>
  );
}
```

### C. `src/pages/Login.js` — logique du formulaire

```jsx
const [email, setEmail] = useState(""); // État qui contient l'email saisi.
const [password, setPassword] = useState(""); // État qui contient le mot de passe.
const [error, setError] = useState(""); // État du message d'erreur.
const navigate = useNavigate(); // Fonction de navigation fournie par React Router.

useEffect(() => { document.title = "Connexion | CineFlix"; }, []);
// useEffect s'exécute après le rendu ; [] signifie une seule fois au montage.

function handleSubmit(event) { // Fonction appelée à l'envoi du formulaire.
  event.preventDefault(); // Évite le rechargement HTML classique.
  if (!email.trim() || !password.trim()) { // Vérifie les champs vides.
    setError("Veuillez remplir tous les champs."); // Affiche l'erreur.
    return; // Arrête la fonction.
  }
  const name = email.split("@")[0]; // Récupère le texte avant @.
  onLogin({ name, email }); // Envoie un objet au parent via une prop fonction.
  navigate("/movies"); // Redirige vers le catalogue.
}
```

Dans le JSX du formulaire, `value={email}` relie le champ à l'état et `onChange={(e) => setEmail(e.target.value)}` actualise l'état à chaque frappe. C'est un formulaire contrôlé.

### D. `src/pages/Todo.js` — logique de la liste

```jsx
const [tasks, setTasks] = useState([ // État : tableau des tâches.
  { id: 1, text: "Regarder un film", done: false }
]);
const [task, setTask] = useState(""); // Texte tapé dans le champ.

function addTask(event) { // Ajout d'une tâche.
  event.preventDefault(); // Empêche le rechargement.
  if (!task.trim()) return; // Ignore une saisie vide.
  const newTask = { id: Date.now(), text: task.trim(), done: false }; // Crée un objet tâche.
  setTasks([...tasks, newTask]); // Spread copie les anciennes tâches et ajoute la nouvelle.
  setTask(""); // Vide le champ.
}

function toggleTask(id) { // Coche ou décoche une tâche.
  setTasks(tasks.map((item) => // map parcourt toutes les tâches et construit un nouveau tableau.
    item.id === id ? { ...item, done: !item.done } : item
    // Si l'id correspond, copie l'objet puis inverse done ; sinon garde l'objet.
  ));
}

function deleteTask(id) { // Supprime une tâche.
  setTasks(tasks.filter((item) => item.id !== id)); // filter garde les autres tâches.
}
```

Dans l'affichage, `tasks.map(...)` crée une ligne par tâche. `key={item.id}` donne une clé à chaque élément. `checked={item.done}` lie la case à cocher à l'état. `onChange` appelle `toggleTask`. Le bouton Supprimer appelle `deleteTask(item.id)`.

### E. `src/pages/Movies.js` — recherche et filtre

```jsx
const [search, setSearch] = useState(""); // Mémorise le texte recherché.
const [genre, setGenre] = useState("Tous"); // Mémorise le genre sélectionné.
const filteredMovies = movies.filter((movie) => { // filter construit un tableau filtré.
  const matchesSearch = movie.title.toLowerCase().includes(search.toLowerCase());
  // Vérifie si le titre contient le texte recherché sans distinguer majuscules/minuscules.
  const matchesGenre = genre === "Tous" || movie.genre === genre;
  // Tous accepte tous les genres ; sinon le genre doit correspondre.
  return matchesSearch && matchesGenre; // Les deux conditions doivent être vraies.
});
```

Ensuite `filteredMovies.map(...)` transforme chaque film en carte. `Link to={`/movie/${movie.id}`}` ouvre la route de détail du film.

### F. `src/pages/MovieDetails.js` — route dynamique

```jsx
const { id } = useParams(); // Lit la valeur de :id dans l'adresse URL.
const movie = movies.find((item) => item.id === Number(id)); // find cherche le film correspondant.
if (!movie) return <Navigate to="/movies" replace />; // Redirige si l'id n'existe pas.
```

### G. `src/components/Layout.js` — Drawer

Le composant reçoit `user` et `onLogout` en props. `NavLink` crée les liens Movies et Todo List. `Outlet` est l'emplacement où React Router affiche la page enfant sélectionnée. `useNavigate()` permet de revenir à `/login` après déconnexion. Les classes `drawer`, `drawer-side`, `menu`, `btn`, `card` sont des classes DaisyUI.

### H. `src/components/ProtectedRoute.js`

`if (!user)` signifie : si aucun utilisateur n'est défini, retourner `<Navigate to="/login" />`. Sinon, `return children` affiche le composant enfant. `children` est le contenu placé entre les balises du composant parent.

## 4. Notions du cours à retenir

- **Composant** : fonction qui retourne du JSX. Les noms commencent par une majuscule.
- **JSX** : syntaxe qui permet d'écrire une interface proche du HTML dans JavaScript ; en JSX, on écrit `className`.
- **Props** : données ou fonctions transmises du parent vers l'enfant.
- **useState** : mémorise une valeur et fournit une fonction pour la modifier.
- **useEffect** : exécute un effet après le rendu. `[]` = au montage ; `[variable]` = lorsque cette variable change.
- **map** : transforme chaque élément d'un tableau en un nouvel élément.
- **filter** : retourne les éléments qui respectent une condition.
- **find** : retourne le premier élément correspondant.
- **Spread `...`** : copie les éléments d'un tableau ou les propriétés d'un objet dans une nouvelle structure.
- **BrowserRouter / Routes / Route / Link / useParams** : navigation et lecture des paramètres d'URL.
- **DaisyUI** : composants de style prêts à l'emploi au-dessus de Tailwind CSS.

## 5. Attention pour l'oral

La connexion de cette version est une simulation front-end : n'importe quelle adresse email valide et un mot de passe non vide fonctionnent. Il n'y a pas de serveur, pas de base de données et pas de sécurité réelle. Les tâches sont conservées dans l'état React uniquement ; un rechargement de la page les réinitialise.

Les supports utilisés sont : 4.1 React (structure, composants, JSX et props), 4.2 React v2 (spread, useEffect et tableaux), 4.3 React/DaisyUI (React Router, Tailwind et DaisyUI).
