import { BrowserRouter, Link, Navigate, NavLink, Route, Routes } from "react-router";
import EstimarTiempo from "./pages/EstimarTiempo.jsx";

function NoEncontrada() {
  return (
    <div className="mesa">
      <section>
        <h1>Esta página no existe</h1>
        <p><Link to="/estimar">Ir a Estimar tiempo</Link></p>
      </section>
    </div>
  );
}

export default function App() {
  return (
    <BrowserRouter>
      <header>
        <nav aria-label="Menú principal">
          <Link className="marca" to="/">RíoRutas</Link>
          <NavLink to="/estimar">Estimar tiempo</NavLink>
        </nav>
      </header>
      <main>
        <Routes>
          <Route index element={<Navigate to="/estimar" replace />} />
          <Route path="/estimar" element={<EstimarTiempo />} />
          <Route path="*" element={<NoEncontrada />} />
        </Routes>
      </main>
    </BrowserRouter>
  );
}
