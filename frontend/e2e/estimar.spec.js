import { expect, test } from "@playwright/test";

const panel = (page) => page.getByRole("region", { name: "Resultado" });
const boton = (page) => page.getByRole("button", { name: /Estima/ });

async function elegirRuta(page, origen, destino) {
  await page.getByLabel("Origen").selectOption({ label: origen });
  await page.getByLabel("Destino").selectOption({ label: destino });
}

async function estimar(page, horas) {
  await boton(page).click();
  await expect(panel(page).getByText(`≈ ${horas} h`, { exact: true })).toBeInViewport();
}

async function desborde(page) {
  return page.evaluate(() => document.documentElement.scrollWidth - document.documentElement.clientWidth);
}

test.describe("con el modelo disponible", () => {
  test.beforeEach(async ({ page }) => {
    await page.goto("/");
    await expect(page.getByLabel("Origen")).toBeEnabled();
  });

  test("se llega desde el menú", async ({ page }) => {
    await expect(page).toHaveURL(/\/estimar$/);
    await expect(page.getByRole("link", { name: "Estimar tiempo" })).toHaveAttribute("aria-current", "page");
  });

  test("estima una surcada y una bajada, cada una con su margen", async ({ page }) => {
    await elegirRuta(page, "Iquitos", "Requena");
    await expect(page.getByLabel("Sentido")).toHaveValue("surcada");
    await expect(page.getByLabel("Distancia (km)")).toHaveValue("160,5");
    await estimar(page, "8");
    await expect(panel(page)).toContainText("(± 1,3 h)");

    await elegirRuta(page, "Requena", "Iquitos");
    await expect(page.getByLabel("Sentido")).toHaveValue("bajada");
    await estimar(page, "5");
    await expect(panel(page)).toContainText("(± 1,3 h)");
  });

  test("la cifra y la tira del río se ven a la vez", async ({ page }) => {
    await elegirRuta(page, "Iquitos", "Requena");
    await estimar(page, "8");
    await expect(page.getByRole("img", { name: /Duración estimada: 8 horas/ })).toBeInViewport();
  });

  test("los errores de datos se corrigen con el teclado sin perder el foco", async ({ page }) => {
    await boton(page).click();
    await expect(page.getByLabel("Origen")).toBeFocused();
    await page.getByLabel("Distancia (km)").fill("1,200");
    await expect(page.getByLabel("Distancia (km)")).toBeFocused();
    await elegirRuta(page, "Iquitos", "Requena");
    await estimar(page, "8");
    await expect(page.getByText(/Escribe una distancia/)).toBeHidden();
  });

  test("si se pierde la conexión avisa a la vista y deja reintentar", async ({ page }) => {
    await elegirRuta(page, "Iquitos", "Requena");
    await page.route("**/api/predecir/", (ruta) => ruta.abort());
    await boton(page).click();
    await expect(panel(page).getByRole("alert")).toBeInViewport();
    await expect(boton(page)).toBeFocused();
    await page.unroute("**/api/predecir/");
    await estimar(page, "8");
    await expect(panel(page).getByRole("alert")).toBeHidden();
  });

  test("la página no se desborda a lo ancho", async ({ page }) => {
    expect(await desborde(page)).toBe(0);
    await elegirRuta(page, "Iquitos", "Requena");
    await estimar(page, "8");
    expect(await desborde(page)).toBe(0);
  });
});

test("sin modelo lo dice y no deja estimar", async ({ page }) => {
  await page.route("**/api/modelo/", (ruta) => ruta.fulfill({
    status: 503, headers: { "access-control-allow-origin": "*" }, json: { detail: "x" },
  }));
  await page.goto("/estimar");
  await expect(page.getByRole("alert")).toContainText("todavía no está disponible");
  await expect(boton(page)).toBeDisabled();
});

test("una dirección desconocida ofrece volver", async ({ page }) => {
  await page.goto("/otra");
  await page.getByRole("link", { name: "Ir a Estimar tiempo" }).click();
  await expect(page.getByRole("heading", { name: "Estimar tiempo de viaje" })).toBeVisible();
});
