import { render, screen } from "@testing-library/react";
import { describe, expect, test } from "vitest";
import { RESULTADO } from "../pruebas/datos.js";
import CartaRio from "./CartaRio.jsx";
import { VIAJE_INICIAL } from "./viaje.js";

const VIAJE = { ...VIAJE_INICIAL, origen: "iquitos", destino: "requena", sentido: "surcada" };
const tira = () => screen.getByRole("img");

describe("CartaRio", () => {
  test("describe puertos, corriente y duración, y avisa que es un esquema", () => {
    render(<CartaRio viaje={VIAJE} resultado={RESULTADO} />);
    expect(tira()).toHaveAccessibleName(
      "Esquema del viaje de Iquitos a Requena, sin escala geográfica. La corriente va en contra. Duración estimada: 11,5 horas, con un margen de error de 1,8 horas.",
    );
  });

  test("antes de estimar no habla de horas ni dibuja la escala", () => {
    const { container } = render(<CartaRio viaje={VIAJE} resultado={null} />);
    expect(tira()).toHaveAccessibleName(
      "Esquema del viaje de Iquitos a Requena, sin escala geográfica. La corriente va en contra.",
    );
    expect(container).not.toHaveTextContent(/horas|\d+ h/);
    expect(container.querySelector(".derrota")).toBeNull();
  });

  test("señala la duración sobre el marco y la explica en la leyenda", () => {
    const { container } = render(<CartaRio viaje={VIAJE} resultado={RESULTADO} />);
    expect(container.querySelector(".cota")).toHaveTextContent("≈ 11,5 h");
    expect(screen.getByText(/La franja sombreada es el margen de error/)).toBeInTheDocument();
  });

  test("la leyenda queda fuera de la imagen para los lectores de pantalla", () => {
    render(<CartaRio viaje={VIAJE} resultado={null} />);
    expect(tira()).not.toContainElement(screen.getByText(/Las flechas muestran la corriente/));
  });

  test("solo anima la ruta cuando la estimación es nueva", () => {
    const { container, rerender } = render(<CartaRio viaje={VIAJE} resultado={RESULTADO} nueva />);
    expect(container.querySelector(".derrota")).toHaveAttribute("data-nueva");
    rerender(<CartaRio viaje={VIAJE} resultado={RESULTADO} nueva={false} />);
    expect(container.querySelector(".derrota")).not.toHaveAttribute("data-nueva");
  });
});
