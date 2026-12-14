import React, { useEffect, useState } from "react";
import { Link } from "react-router-dom";
import movies from "../data/movies";

export default function Movies() {
  const [search, setSearch] = useState("");
  const [genre, setGenre] = useState("Tous");

  useEffect(() => {
    document.title = "Movies | CineFlix";
  }, []);

  const filteredMovies = movies.filter((movie) => {
    const matchesSearch = movie.title.toLowerCase().includes(search.toLowerCase());
    const matchesGenre = genre === "Tous" || movie.genre === genre;
    return matchesSearch && matchesGenre;
  });

  return (
    <section>
      <div className="mb-8">
        <p className="text-primary font-semibold tracking-widest text-sm">CINEFLIX ORIGINAL</p>
        <h1 className="text-4xl md:text-5xl font-black mt-2">Explore Movies</h1>
        <p className="text-base-content/60 mt-3">Choisis un film et découvre son histoire.</p>
      </div>
      <div className="flex flex-col sm:flex-row gap-3 mb-8">
        <input className="input input-bordered flex-1" placeholder="Rechercher un film..."
          value={search} onChange={(e) => setSearch(e.target.value)} />
        <select className="select select-bordered sm:w-56" value={genre} onChange={(e) => setGenre(e.target.value)}>
          <option>Tous</option>
          <option>Science-fiction</option>
          <option>Action</option>
          <option>Aventure</option>
          <option>Romance</option>
        </select>
      </div>
      <div className="grid sm:grid-cols-2 lg:grid-cols-3 gap-6">
        {filteredMovies.map((movie) => (
          <article className="card bg-base-200 border border-white/10 shadow-xl overflow-hidden" key={movie.id}>
            <figure><img className="poster" src={movie.image} alt={movie.title}
              onError={(e) => {e.currentTarget.src = "https://placehold.co/500x700/171725/ffffff?text=CineFlix";}} /></figure>
            <div className="card-body">
              <div className="flex justify-between items-start gap-2">
                <h2 className="card-title">{movie.title}</h2>
                <span className="badge badge-warning">★ {movie.rating}</span>
              </div>
              <p className="text-sm text-base-content/60">{movie.year} • {movie.genre}</p>
              <p className="text-sm line-clamp-2">{movie.description}</p>
              <div className="card-actions justify-end mt-3">
                <Link to={`/movie/${movie.id}`} className="btn btn-primary btn-sm">Voir détails</Link>
              </div>
            </div>
          </article>
        ))}
      </div>
      {filteredMovies.length === 0 && <p className="text-center text-base-content/60 py-12">Aucun film trouvé.</p>}
    </section>
  );
}
