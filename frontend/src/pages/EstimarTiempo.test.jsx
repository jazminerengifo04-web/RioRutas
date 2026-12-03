import { act, render, screen, waitFor, within } from "@testing-library/react";
import userEvent from "@testing-library/user-event";
import { describe, expect, test, vi } from "vitest";
import { json, META, RESULTADO, simularApi } from "../pruebas/datos.js";
import EstimarTiempo from "./EstimarTiempo.jsx";

function abrir(api) {
  const fetchFalso = simularApi(api);
  const usuario = userEvent.setup();
  const { container } = render(<EstimarTiempo />);
  return { fetchFalso, usuario, container };
}

const origen = () => screen.getByLabelText("Origen");
const destino = () => screen.getByLabelText("Destino");
const distancia = () => screen.getByLabelText("Distancia (km)");
const sentido = () => screen.getByLabelText("Sentido");
const boton = () => screen.getByRole("button", { name: /Estima/ });
const panel = () => screen.getByRole("region", { name: "Resultado" });
const textos = (control) => within(control).getAllByRole("option").map((opcion) => opcion.textContent);

const rutasListas = () => waitFor(() => expect(origen()).toBeEnabled());

async function elegirRuta(usuario, hasta = "Requena") {
  await rutasListas();
  await usuario.selectOptions(origen(), "Iquitos");
  await usuario.selectOptions(destino(), hasta);
}

async function estimarRuta(usuario) {
  await elegirRuta(usuario);
  await usuario.click(boton());
  await within(panel()).findByText("≈ 11,5 h");
}

describe("rutas", () => {
  test("carga los puertos del modelo y filtra los destinos según el origen", async () => {
    const { usuario } = abrir();
    await rutasListas();
    await usuario.selectOptions(origen(), "Iquitos");
    expect(textos(destino())).toEqual(["Elige un destino", "Requena", "Santa Rosa"]);
  });

  test("prellena la distancia y el sentido de la ruta", async () => {
    const { usuario } = abrir();
    await elegirRuta(usuario);
    expect(distancia()).toHaveValue("160");
    expect(sentido()).toHaveValue("surcada");
  });

  test("no ofrece un sentido que la ruta no tiene en los datos", async () => {
    const { usuario } = abrir();
    await elegirRuta(usuario);
    expect(textos(sentido())).toEqual(["Surcada (río arriba)"]);
    await elegirRuta(usuario, "Santa Rosa");
    expect(textos(sentido())).toEqual(["Bajada (río abajo)"]);
  });

  test("borra el destino si ya no existe desde el nuevo origen", async () => {
    const { usuario } = abrir();
    await elegirRuta(usuario);
    await usuario.selectOptions(origen(), "Requena");
    expect(destino()).toHaveValue("");
    expect(distancia()).toHaveValue("");
  });
});

describe("estimación", () => {
  test("muestra horas, margen, versión y dónde se midió el error", async () => {
    const { usuario, fetchFalso } = abrir();
    await elegirRuta(usuario);
    await usuario.selectOptions(screen.getByLabelText("Embarcación"), "rapido");
    await usuario.click(boton());
    const estado = within(panel()).getByRole("status");
    await waitFor(() => expect(estado).toHaveTextContent("≈ 11,5 h"));
    expect(estado).toHaveTextContent("(± 1,8 h)");
    expect(estado).toHaveTextContent("Modelo v1.0. Error medido en 64 viajes que el modelo no vio.");
    expect(JSON.parse(fetchFalso.mock.calls.at(-1)[1].body)).toEqual({
      origen: "iquitos", destino: "requena", tipo_embarcacion: "rapido",
      sentido: "surcada", temporada: "creciente", distancia_km: 160,
    });
  });

  test("acepta la distancia con coma y la envía como número", async () => {
    const { usuario, fetchFalso } = abrir();
    await elegirRuta(usuario);
    await usuario.clear(distancia());
    await usuario.type(distancia(), "159,9");
    await usuario.click(boton());
    await within(panel()).findByText("≈ 11,5 h");
    expect(JSON.parse(fetchFalso.mock.calls.at(-1)[1].body).distancia_km).toBe(159.9);
  });

  test("marca el resultado como desactualizado al cambiar un dato", async () => {
    const { usuario } = abrir();
    await estimarRuta(usuario);
    await usuario.selectOptions(screen.getByLabelText("Temporada"), "vaciante");
    expect(within(panel()).getByText(/Cambiaste los datos/)).toBeVisible();
  });

  test("no repite la animación si se deshace un cambio", async () => {
    const { usuario, container } = abrir();
    await estimarRuta(usuario);
    expect(container.querySelector(".derrota")).toHaveAttribute("data-nueva");
    await usuario.selectOptions(screen.getByLabelText("Temporada"), "vaciante");
    await usuario.selectOptions(screen.getByLabelText("Temporada"), "creciente");
    expect(container.querySelector(".derrota")).not.toHaveAttribute("data-nueva");
  });

  test("mientras estima conserva el foco y no envía dos veces", async () => {
    let responder;
    const { usuario, fetchFalso } = abrir({ predecir: () => new Promise((r) => { responder = r; }) });
    await elegirRuta(usuario);
    await usuario.click(boton());
    expect(boton()).toHaveAccessibleName("Estimando…");
    expect(boton()).toHaveAttribute("aria-disabled", "true");
    expect(boton()).toHaveFocus();
    await usuario.click(boton());
    expect(fetchFalso).toHaveBeenCalledTimes(2); // modelo + una sola predicción
    responder(await json(RESULTADO));
    await within(panel()).findByText("≈ 11,5 h");
    expect(boton()).toHaveFocus();
  });

  test("avisa si la primera consulta tarda", async () => {
    const { usuario } = abrir({ predecir: () => new Promise(() => {}) });
    await elegirRuta(usuario);
    vi.useFakeTimers({ shouldAdvanceTime: true });
    await usuario.click(boton());
    await act(() => vi.advanceTimersByTimeAsync(3000));
    expect(within(panel()).getByText(/La primera consulta carga el modelo/)).toBeVisible();
    vi.useRealTimers();
  });
});

describe("errores de datos", () => {
  test("pide el origen, lo enfoca y no llama a la API", async () => {
    const { usuario, fetchFalso } = abrir();
    await rutasListas();
    await usuario.click(boton());
    expect(screen.getByText("Elige el puerto de origen.")).toBeVisible();
    expect(screen.queryByText("Elige el puerto de destino.")).not.toBeInTheDocument();
    expect(origen()).toHaveFocus();
    expect(origen()).toBeInvalid();
    expect(fetchFalso).toHaveBeenCalledTimes(1);
  });

  test("no quita el foco mientras se corrige otro campo", async () => {
    const { usuario } = abrir();
    await rutasListas();
    await usuario.click(boton());
    expect(origen()).toBeInvalid();
    await usuario.click(distancia());
    await usuario.type(distancia(), "160");
    expect(distancia()).toHaveFocus();
    expect(distancia()).toHaveValue("160");
  });

  test("borra los errores que la ruta elegida ya resuelve", async () => {
    const { usuario } = abrir();
    await rutasListas();
    await usuario.click(boton());
    expect(screen.getByText(/Escribe una distancia/)).toBeVisible();
    await elegirRuta(usuario);
    expect(screen.queryByText(/Escribe una distancia/)).not.toBeInTheDocument();
    expect(distancia()).toBeValid();
  });

  test.each(["0", "3001", "1,200", "lejos"])("rechaza una distancia de «%s»", async (texto) => {
    const { usuario } = abrir();
    await elegirRuta(usuario);
    await usuario.clear(distancia());
    await usuario.type(distancia(), texto);
    await usuario.click(boton());
    expect(screen.getByText("Escribe una distancia entre 1 y 3000 km, por ejemplo 160 o 159,9.")).toBeVisible();
    expect(distancia()).toHaveFocus();
  });

  test("muestra y enfoca el campo que rechaza la API", async () => {
    const { usuario } = abrir({ predecir: () => json({ destino: ["Destino no válido."] }, 400) });
    await elegirRuta(usuario);
    await usuario.click(boton());
    expect(await screen.findByText("Destino no válido.")).toBeVisible();
    await waitFor(() => expect(destino()).toHaveFocus());
    expect(destino()).toBeInvalid();
  });
});

describe("errores del servicio", () => {
  test("si se pierde la conexión avisa en el resultado y conserva lo escrito", async () => {
    const { usuario } = abrir({ predecir: () => Promise.reject(new TypeError("x")) });
    await elegirRuta(usuario);
    await usuario.click(boton());
    expect(await within(panel()).findByRole("alert")).toHaveTextContent("No hay conexión");
    expect(destino()).toHaveValue("requena");
  });

  test("tras un fallo, la cifra que queda se presenta como anterior", async () => {
    let falla = false;
    const { usuario, container } = abrir({
      predecir: () => (falla ? Promise.reject(new TypeError("x")) : json(RESULTADO)),
    });
    await estimarRuta(usuario);
    falla = true;
    await usuario.click(boton());
    await within(panel()).findByRole("alert");
    expect(within(panel()).getByText("Esta es la estimación anterior.")).toBeVisible();
    expect(container.querySelector(".derrota")).toBeNull();
  });

  test("sin modelo lo explica y permite reintentar", async () => {
    let intentos = 0;
    const { usuario } = abrir({
      modelo: () => (intentos++ === 0 ? json({ detail: "x" }, 503) : json(META)),
    });
    expect(await screen.findByRole("alert")).toHaveTextContent("todavía no está disponible");
    expect(panel()).not.toHaveTextContent("Elige la ruta");
    expect(boton()).toBeDisabled();
    await usuario.click(screen.getByRole("button", { name: "Reintentar" }));
    await rutasListas();
    expect(screen.queryByRole("alert")).not.toBeInTheDocument();
    expect(panel()).toHaveTextContent("Elige la ruta");
  });

  test("avisa si el modelo no trae rutas", async () => {
    abrir({ modelo: () => json({ ...META, rutas: [] }) });
    expect(await screen.findByRole("alert")).toHaveTextContent("no tiene rutas");
  });
});

describe("datos simulados", () => {
  const simulado = {
    modelo: () => json({ ...META, datos: "simulados" }),
    predecir: () => json({ ...RESULTADO, datos: "simulados" }),
  };

  test("lo declara antes de estimar", async () => {
    abrir(simulado);
    expect(await screen.findByRole("note")).toHaveTextContent("Datos simulados. Este modelo no aprendió de viajes reales.");
  });

  test("el resultado no habla de viajes reales", async () => {
    const { usuario } = abrir(simulado);
    await estimarRuta(usuario);
    expect(panel()).toHaveTextContent("En viajes simulados, el modelo se desvía 1,8 h en promedio. No dice cuánto se desvía un viaje real.");
    expect(panel()).toHaveTextContent("Error medido en 64 viajes simulados que el modelo no vio.");
    expect(panel()).not.toHaveTextContent("La duración real se desvía");
  });

  test("lo declara aunque solo lo diga la respuesta", async () => {
    const { usuario } = abrir({ predecir: simulado.predecir });
    await estimarRuta(usuario);
    expect(panel()).toHaveTextContent("viajes simulados");
  });

  test("con datos reales no muestra el aviso", async () => {
    const { usuario } = abrir({ modelo: () => json({ ...META, datos: "reales" }) });
    await estimarRuta(usuario);
    expect(screen.queryByRole("note")).not.toBeInTheDocument();
    expect(panel()).toHaveTextContent("La duración real se desvía 1,8 h");
  });
});
