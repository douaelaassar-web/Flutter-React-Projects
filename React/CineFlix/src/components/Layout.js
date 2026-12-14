import React from "react";
import { NavLink, Outlet, useNavigate } from "react-router-dom";

export default function Layout({ user, onLogout }) {
  const navigate = useNavigate();

  function logout() {
    onLogout();
    navigate("/login");
  }

  return (
    <div className="drawer lg:drawer-open min-h-screen page-bg">
      <input id="cineflix-drawer" type="checkbox" className="drawer-toggle" />
      <div className="drawer-content flex flex-col">
        <header className="navbar bg-base-200/90 border-b border-white/10 sticky top-0 z-20 px-4">
          <div className="flex-none lg:hidden">
            <label htmlFor="cineflix-drawer" className="btn btn-square btn-ghost" aria-label="Ouvrir le menu">☰</label>
          </div>
          <div className="flex-1">
            <span className="text-xl font-black tracking-wider text-primary">CINEFLIX</span>
          </div>
          <div className="flex-none gap-3">
            <span className="hidden sm:inline text-sm text-base-content/70">Bonjour, {user?.name}</span>
            <button className="btn btn-sm btn-outline btn-error" onClick={logout}>Déconnexion</button>
          </div>
        </header>
        <main className="p-4 md:p-8 w-full max-w-7xl mx-auto">
          <Outlet />
        </main>
      </div>
      <div className="drawer-side">
        <label htmlFor="cineflix-drawer" aria-label="Fermer le menu" className="drawer-overlay"></label>
        <aside className="w-72 min-h-full bg-base-200 text-base-content p-5 border-r border-white/10">
          <div className="mb-10 px-3 pt-3">
            <div className="text-3xl font-black text-primary">CINEFLIX</div>
            <p className="text-xs tracking-[.25em] text-base-content/50 mt-1">YOUR MOVIE SPACE</p>
          </div>
          <p className="px-4 text-xs uppercase tracking-widest text-base-content/40 mb-2">Menu principal</p>
          <ul className="menu gap-2">
            <li><NavLink to="/movies" className={({isActive}) => isActive ? "active-link" : ""}>🎬 Movies</NavLink></li>
            <li><NavLink to="/todo" className={({isActive}) => isActive ? "active-link" : ""}>✓ Todo List</NavLink></li>
          </ul>
          <div className="mt-12 rounded-2xl bg-primary/10 border border-primary/20 p-4">
            <p className="font-bold">Bienvenue sur CineFlix !</p>
            <p className="text-xs text-base-content/60 mt-2">Découvre des films et organise tes tâches.</p>
          </div>
        </aside>
      </div>
    </div>
  );
}
