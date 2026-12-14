import React, { useEffect, useState } from "react";

export default function Todo() {
  const [tasks, setTasks] = useState([
    { id: 1, text: "Regarder un film", done: false },
    { id: 2, text: "Préparer le contrôle React", done: true }
  ]);
  const [task, setTask] = useState("");

  useEffect(() => {
    document.title = "Todo List | CineFlix";
  }, []);

  function addTask(event) {
    event.preventDefault();
    if (!task.trim()) return;
    const newTask = { id: Date.now(), text: task.trim(), done: false };
    setTasks([...tasks, newTask]);
    setTask("");
  }

  function toggleTask(id) {
    setTasks(tasks.map((item) =>
      item.id === id ? { ...item, done: !item.done } : item
    ));
  }

  function deleteTask(id) {
    setTasks(tasks.filter((item) => item.id !== id));
  }

  const completed = tasks.filter((item) => item.done).length;

  return (
    <section className="max-w-3xl mx-auto">
      <p className="text-primary font-semibold tracking-widest text-sm">STAY ORGANIZED</p>
      <h1 className="text-4xl font-black mt-2">My Todo List</h1>
      <p className="text-base-content/60 mt-3 mb-8">Organise tes tâches facilement.</p>
      <div className="stats stats-vertical sm:stats-horizontal shadow bg-base-200 w-full mb-6">
        <div className="stat"><div className="stat-title">Total tâches</div><div className="stat-value">{tasks.length}</div></div>
        <div className="stat"><div className="stat-title">Terminées</div><div className="stat-value text-success">{completed}</div></div>
        <div className="stat"><div className="stat-title">Restantes</div><div className="stat-value text-primary">{tasks.length - completed}</div></div>
      </div>
      <form onSubmit={addTask} className="flex flex-col sm:flex-row gap-3 mb-6">
        <input className="input input-bordered flex-1" placeholder="Écrire une nouvelle tâche..."
          value={task} onChange={(e) => setTask(e.target.value)} />
        <button className="btn btn-primary" type="submit">＋ Ajouter</button>
      </form>
      <div className="space-y-3">
        {tasks.map((item) => (
          <div key={item.id} className="flex items-center gap-3 bg-base-200 border border-white/10 rounded-xl p-4">
            <input type="checkbox" className="checkbox checkbox-primary" checked={item.done}
              onChange={() => toggleTask(item.id)} />
            <span className={`flex-1 ${item.done ? "line-through text-base-content/40" : ""}`}>{item.text}</span>
            <button className="btn btn-ghost btn-sm text-error" onClick={() => deleteTask(item.id)}>Supprimer</button>
          </div>
        ))}
        {tasks.length === 0 && <p className="text-center text-base-content/50 py-10">Aucune tâche. Ajoute ta première tâche !</p>}
      </div>
    </section>
  );
}
