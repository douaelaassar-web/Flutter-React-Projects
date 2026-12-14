import React, { useState } from "react";
import { BrowserRouter, Routes, Route, Navigate } from "react-router-dom";
import Login from "./pages/Login";
import Movies from "./pages/Movies";
import MovieDetails from "./pages/MovieDetails";
import Todo from "./pages/Todo";
import Layout from "./components/Layout";
import ProtectedRoute from "./components/ProtectedRoute";

function PrivateLayout({ user, onLogout }) {
  return (
    <ProtectedRoute user={user}>
      <Layout user={user} onLogout={onLogout} />
    </ProtectedRoute>
  );
}

export default function App() {
  const [user, setUser] = useState(null);

  return (
    <BrowserRouter>
      <Routes>
        <Route path="/login" element={user ? <Navigate to="/movies" replace /> : <Login onLogin={setUser} />} />
        <Route element={<PrivateLayout user={user} onLogout={() => setUser(null)} />}>
          <Route path="/" element={<Navigate to="/movies" replace />} />
          <Route path="/movies" element={<Movies />} />
          <Route path="/movie/:id" element={<MovieDetails />} />
          <Route path="/todo" element={<Todo />} />
        </Route>
        <Route path="*" element={<Navigate to={user ? "/movies" : "/login"} replace />} />
      </Routes>
    </BrowserRouter>
  );
}
