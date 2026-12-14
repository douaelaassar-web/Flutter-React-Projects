import React, { useEffect } from "react";
import { Link, useParams, Navigate } from "react-router-dom";
import movies from "../data/movies";

export default function MovieDetails() {
  const { id } = useParams();
  const movie = movies.find((item) => item.id === Number(id));

  useEffect(() => {
    document.title = movie ? `${movie.title} | CineFlix` : "Film introuvable";
  }, [movie]);

  if (!movie) return <Navigate to="/movies" replace />;

  return (
    <div className="max-w-4xl mx-auto">
      <Link to="/movies" className="btn btn-ghost mb-6">← Retour aux films</Link>
      <div className="grid md:grid-cols-2 gap-8 items-start">
        <img src={movie.image} alt={movie.title} className="rounded-2xl w-full shadow-2xl"
          onError={(e) => {e.currentTarget.src = "https://placehold.co/500x700/171725/ffffff?text=CineFlix";}} />
        <div>
          <span className="badge badge-primary">{movie.genre}</span>
          <h1 className="text-4xl font-black mt-4">{movie.title}</h1>
          <p className="text-base-content/60 mt-2">{movie.year} • ★ {movie.rating}/10</p>
          <h2 className="font-bold text-xl mt-8">Synopsis</h2>
          <p className="leading-7 text-base-content/70 mt-3">{movie.description}</p>
          <button className="btn btn-primary mt-8" onClick={() => alert("Film ajouté à votre liste !")}>＋ Ajouter à ma liste</button>
        </div>
      </div>
    </div>
  );
}
