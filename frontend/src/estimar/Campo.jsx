import { useId } from "react";

/** Etiqueta, control, ayuda y error enlazados para lectores de pantalla. */
export default function Campo({ etiqueta, nombre, error, ayuda, children, ...control }) {
  const id = useId();
  const idNota = `${id}-nota`;
  const nota = error ?? ayuda;
  const Control = children ? "select" : "input";
  return (
    <div className="campo">
      <label htmlFor={id}>{etiqueta}</label>
      <Control
        {...control}
        id={id}
        name={nombre}
        aria-invalid={error ? true : undefined}
        aria-describedby={nota ? idNota : undefined}
      >
        {children}
      </Control>
      {nota && <p id={idNota} className={error ? "nota error" : "nota"}>{nota}</p>}
    </div>
  );
}
