
import React, { useEffect, useState } from "react";
import "./App.css";

// Les clés utilisées pour sauvegarder les données
const USERS_KEY = "users";
const CURRENT_USER_KEY = "user";
const TASKS_KEY = "tasks";
const THEME_KEY = "theme";

function App() {
  // Récupérer les utilisateurs enregistrés
  const [users, setUsers] = useState(() => {
    try {
      return JSON.parse(localStorage.getItem(USERS_KEY)) || [];
    } catch {
      return [];
    }
  });

  // Récupérer l'utilisateur connecté
  const [user, setUser] = useState(() => {
    try {
      return JSON.parse(localStorage.getItem(CURRENT_USER_KEY)) || null;
    } catch {
      return null;
    }
  });

  // Récupérer les tâches
  const [tasks, setTasks] = useState(() => {
    try {
      return JSON.parse(localStorage.getItem(TASKS_KEY)) || [];
    } catch {
      return [];
    }
  });

  // Thème clair ou sombre
  const [theme, setTheme] = useState(
    localStorage.getItem(THEME_KEY) || "light"
  );

  // États des formulaires
  const [task, setTask] = useState("");
  const [name, setName] = useState("");
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [isRegister, setIsRegister] = useState(false);

  // Photo de profil
  const [photo, setPhoto] = useState("");

  // Filtre des tâches
  const [filter, setFilter] = useState("all");

  // Sauvegarder les utilisateurs
  useEffect(() => {
    localStorage.setItem(USERS_KEY, JSON.stringify(users));
  }, [users]);

  // Sauvegarder les tâches
  useEffect(() => {
    localStorage.setItem(TASKS_KEY, JSON.stringify(tasks));
  }, [tasks]);

  // Sauvegarder le thème
  useEffect(() => {
    localStorage.setItem(THEME_KEY, theme);
  }, [theme]);

  // Sauvegarder l'utilisateur connecté
  useEffect(() => {
    if (user) {
      localStorage.setItem(CURRENT_USER_KEY, JSON.stringify(user));
    } else {
      localStorage.removeItem(CURRENT_USER_KEY);
    }
  }, [user]);

  // Charger la photo de profil de l'utilisateur
  useEffect(() => {
    if (user) {
      const savedPhoto = localStorage.getItem("photo_" + user.email);
      setPhoto(savedPhoto || "");
    } else {
      setPhoto("");
    }
  }, [user]);

  // INSCRIPTION
  function register(e) {
    e.preventDefault();

    const cleanName = name.trim();
    const cleanEmail = email.trim().toLowerCase();

    if (!cleanName || !cleanEmail || !password.trim()) {
      alert("Veuillez remplir tous les champs.");
      return;
    }

    const emailExists = users.some(
      u => u.email.trim().toLowerCase() === cleanEmail
    );

    if (emailExists) {
      alert("Cet email est déjà utilisé. Connectez-vous.");
      return;
    }

    const newUser = {
      name: cleanName,
      email: cleanEmail,
      password: password
    };

    const updatedUsers = [...users, newUser];

    setUsers(updatedUsers);
    setUser(newUser);

    localStorage.setItem(USERS_KEY, JSON.stringify(updatedUsers));
    localStorage.setItem(CURRENT_USER_KEY, JSON.stringify(newUser));

    setName("");
    setEmail("");
    setPassword("");
  }

  // CONNEXION CORRIGÉE
  function login(e) {
    e.preventDefault();

    const cleanEmail = email.trim().toLowerCase();

    const foundUser = users.find(
      u =>
        u.email &&
        u.email.trim().toLowerCase() === cleanEmail &&
        u.password === password
    );

    if (foundUser) {
      setUser(foundUser);
      localStorage.setItem(
        CURRENT_USER_KEY,
        JSON.stringify(foundUser)
      );

      setEmail("");
      setPassword("");
    } else {
      alert(
        "Email ou mot de passe incorrect. Vérifiez votre inscription."
      );
    }
  }

  // DÉCONNEXION
  function logout() {
    setUser(null);
    localStorage.removeItem(CURRENT_USER_KEY);
    setEmail("");
    setPassword("");
  }

  // AJOUTER UNE TÂCHE
  function addTask(e) {
    e.preventDefault();

    if (!task.trim()) {
      alert("Écrivez une tâche.");
      return;
    }

    const newTask = {
      id: Date.now(),
      title: task.trim(),
      completed: false,
      email: user.email
    };

    setTasks([...tasks, newTask]);
    setTask("");
  }

  // TERMINER UNE TÂCHE
  function completeTask(id) {
    setTasks(
      tasks.map(t =>
        t.id === id
          ? { ...t, completed: !t.completed }
          : t
      )
    );
  }

  // SUPPRIMER UNE TÂCHE
  function deleteTask(id) {
    setTasks(tasks.filter(t => t.id !== id));
  }

  // CHANGER LA PHOTO DE PROFIL
  function changePhoto(e) {
    const file = e.target.files[0];

    if (!file) return;

    if (!file.type.startsWith("image/")) {
      alert("Veuillez choisir une image.");
      return;
    }

    const reader = new FileReader();

    reader.onload = () => {
      setPhoto(reader.result);
      localStorage.setItem(
        "photo_" + user.email,
        reader.result
      );
    };

    reader.readAsDataURL(file);
  }

  // CHANGER LE THÈME
  function changeTheme() {
    setTheme(theme === "light" ? "dark" : "light");
  }

  // Tâches de l'utilisateur connecté
  const userTasks = tasks.filter(
    t => t.email === user?.email
  );

  // Filtrer les tâches
  const filteredTasks = userTasks.filter(t => {
    if (filter === "active") return !t.completed;
    if (filter === "completed") return t.completed;
    return true;
  });

  // PAGE DE CONNEXION ET INSCRIPTION
  if (!user) {
    return (
      <div className={`auth-container ${theme}`}>
        <div className="auth-card">

          <div className="logo">✓</div>

          <h1>TaskFlow</h1>

          <p>Organisez votre journée facilement.</p>

          <div className="auth-buttons">
            <button
              className={!isRegister ? "selected" : ""}
              onClick={() => setIsRegister(false)}
              type="button"
            >
              Connexion
            </button>

            <button
              className={isRegister ? "selected" : ""}
              onClick={() => setIsRegister(true)}
              type="button"
            >
              Inscription
            </button>
          </div>

          <form onSubmit={isRegister ? register : login}>

            {isRegister && (
              <input
                type="text"
                placeholder="Nom complet"
                value={name}
                onChange={e => setName(e.target.value)}
                required
              />
            )}

            <input
              type="email"
              placeholder="Adresse email"
              value={email}
              onChange={e => setEmail(e.target.value)}
              required
            />

            <input
              type="password"
              placeholder="Mot de passe"
              value={password}
              onChange={e => setPassword(e.target.value)}
              required
            />

            <button className="main-button" type="submit">
              {isRegister ? "Créer un compte" : "Se connecter"}
            </button>

          </form>

          <button className="theme-button" onClick={changeTheme}>
            {theme === "light" ? "🌙 Mode sombre" : "☀️ Mode clair"}
          </button>

        </div>
      </div>
    );
  }

  // PAGE PRINCIPALE
  return (
    <div className={`app ${theme}`}>

      {/* MENU LATÉRAL */}
      <aside className="sidebar">

        <h2>✓ TaskFlow</h2>

        <button className="active">
          ▦ Mes tâches
        </button>

        <button onClick={() => alert("Votre profil est affiché à droite.")}>
          👤 Mon profil
        </button>

        <button onClick={changeTheme}>
          {theme === "light" ? "🌙 Mode sombre" : "☀️ Mode clair"}
        </button>

        <button onClick={logout}>
          ↪ Déconnexion
        </button>

      </aside>

      {/* CONTENU */}
      <main className="content">

        <header>
          <div>
            <h1>Bonjour {user.name} 👋</h1>
            <p>Bienvenue dans votre espace personnel.</p>
          </div>

          <button className="theme-button" onClick={changeTheme}>
            {theme === "light" ? "🌙" : "☀️"}
          </button>
        </header>

        {/* PROFIL */}
        <section className="profile">

          {photo ? (
            <img src={photo} alt="Photo de profil" />
          ) : (
            <div className="avatar">
              {user.name.charAt(0).toUpperCase()}
            </div>
          )}

          <div>
            <h3>{user.name}</h3>
            <p>{user.email}</p>

            <label className="upload">
              Ajouter une photo
              <input
                type="file"
                accept="image/*"
                onChange={changePhoto}
              />
            </label>
          </div>

        </section>

        {/* STATISTIQUES */}
        <section className="stats">

          <div>
            <h3>{userTasks.length}</h3>
            <p>Total des tâches</p>
          </div>

          <div>
            <h3>
              {userTasks.filter(t => t.completed).length}
            </h3>
            <p>Tâches terminées</p>
          </div>

          <div>
            <h3>
              {userTasks.filter(t => !t.completed).length}
            </h3>
            <p>Tâches à faire</p>
          </div>

        </section>

        {/* TO DO LIST */}
        <section className="todo-card">

          <h2>Ma To-Do List</h2>

          <form onSubmit={addTask} className="task-form">

            <input
              type="text"
              placeholder="Ajouter une nouvelle tâche..."
              value={task}
              onChange={e => setTask(e.target.value)}
            />

            <button type="submit">
              + Ajouter
            </button>

          </form>

          {/* FILTRES */}
          <div className="filters">

            <button
              className={filter === "all" ? "selected" : ""}
              onClick={() => setFilter("all")}
            >
              Toutes
            </button>

            <button
              className={filter === "active" ? "selected" : ""}
              onClick={() => setFilter("active")}
            >
              À faire
            </button>

            <button
              className={filter === "completed" ? "selected" : ""}
              onClick={() => setFilter("completed")}
            >
              Terminées
            </button>

          </div>

          {/* LISTE DES TÂCHES */}
          <div className="task-list">

            {filteredTasks.length === 0 ? (
              <p className="empty">
                Aucune tâche pour le moment.
              </p>
            ) : (
              filteredTasks.map(t => (
                <div className="task" key={t.id}>

                  <label>
                    <input
                      type="checkbox"
                      checked={t.completed}
                      onChange={() => completeTask(t.id)}
                    />

                    <span className={t.completed ? "completed" : ""}>
                      {t.title}
                    </span>
                  </label>

                  <button onClick={() => deleteTask(t.id)}>
                    🗑️
                  </button>

                </div>
              ))
            )}

          </div>

        </section>

        <footer>
          TaskFlow - Application To-Do List avec React
        </footer>

      </main>
    </div>
  );
}

export default App;
