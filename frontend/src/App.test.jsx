import { render, screen } from "@testing-library/react";
import { beforeEach, expect, test } from "vitest";
import App from "./App.jsx";
import { simularApi } from "./pruebas/datos.js";

beforeEach(() => { simularApi(); });

const abrir = (ruta) => {
  window.history.replaceState(null, "", ruta);
  render(<App />);
};

test("la raíz lleva a «Estimar tiempo» y lo marca en el menú", async () => {
  abrir("/");
  expect(await screen.findByRole("heading", { name: "Estimar tiempo de viaje" })).toBeVisible();
  expect(window.location.pathname).toBe("/estimar");
  expect(screen.getByRole("link", { name: "Estimar tiempo" })).toHaveAttribute("aria-current", "page");
});

test("una dirección desconocida ofrece volver", () => {
  abrir("/otra");
  expect(screen.getByRole("link", { name: "Ir a Estimar tiempo" })).toHaveAttribute("href", "/estimar");
});
