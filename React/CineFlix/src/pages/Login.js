import React, { useState, useEffect } from "react";
import { useNavigate } from "react-router-dom";

export default function Login({ onLogin }) {
  const [email, setEmail] = useState("");
  const [password, setPassword] = useState("");
  const [error, setError] = useState("");
  const navigate = useNavigate();

  useEffect(() => {
    document.title = "Connexion | CineFlix";
  }, []);

  function handleSubmit(event) {
    event.preventDefault();
    if (!email.trim() || !password.trim()) {
      setError("Veuillez remplir tous les champs.");
      return;
    }
    const name = email.split("@")[0];
    onLogin({ name, email });
    navigate("/movies");
  }

  return (
    <div className="page-bg min-h-screen flex items-center justify-center p-5">
      <div className="w-full max-w-5xl grid md:grid-cols-2 rounded-3xl overflow-hidden border border-white/10 bg-base-200 shadow-2xl">
        <div className="hidden md:flex flex-col justify-end p-10 min-h-[600px] bg-cover bg-center"
          style={{backgroundImage: "linear-gradient(0deg, rgba(0,0,0,.9), rgba(0,0,0,.1)), url(https://image.tmdb.org/t/p/original/8bcoRX3hQRHufLPSDUsy3w2W0WF.jpg)"}}>
          <span className="badge badge-primary mb-4">WELCOME TO CINEFLIX</span>
          <h1 className="text-5xl font-black leading-tight">Your next<br/>movie night<br/>starts here.</h1>
          <p className="mt-4 text-white/70">Découvre ton prochain film préféré.</p>
        </div>
        <div className="p-8 md:p-12 flex flex-col justify-center">
          <div className="text-3xl font-black text-primary mb-2">CINEFLIX</div>
          <h2 className="text-2xl font-bold mt-6">Connexion</h2>
          <p className="text-base-content/60 mb-8">Connecte-toi pour accéder à ta plateforme.</p>
          <form onSubmit={handleSubmit} className="space-y-5">
            <label className="form-control w-full">
              <span className="label-text mb-2">Adresse email</span>
              <input className="input input-bordered w-full" type="email" placeholder="exemple@email.com"
                value={email} onChange={(e) => setEmail(e.target.value)} />
            </label>
            <label className="form-control w-full">
              <span className="label-text mb-2">Mot de passe</span>
              <input className="input input-bordered w-full" type="password" placeholder="••••••••"
                value={password} onChange={(e) => setPassword(e.target.value)} />
            </label>
            {error && <div className="alert alert-error text-sm">{error}</div>}
            <button type="submit" className="btn btn-primary w-full">Se connecter</button>
          </form>
          <p className="text-xs text-base-content/50 mt-6">Démo pédagogique : utilise une adresse email et un mot de passe quelconques.</p>
        </div>
      </div>
    </div>
  );
}
