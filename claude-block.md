# Steroids for Claude

> Va bajo su propio título de primer nivel. Si instalas graphify, `graphify install --platform claude` reemplaza
> todo desde `# graphify` hasta el siguiente `# `; aquí no lo alcanza. Después de cualquier `graphify install`, revisa
> que este bloque siga aquí.

Tu memoria entre sesiones es la bóveda en `{{BOVEDA}}`. Empiezas cada sesión en blanco: lo que no está escrito ahí,
no existe para ti.

## Al abrir

1. `cd {{BOVEDA}} && git pull --rebase` si tiene remoto.
2. Lee `wiki/index.md` y las últimas líneas de `log.md`.
3. Di en corto en qué se quedó la última sesión.

## Mientras trabajas

- **El wiki antes que adivinar.** Busca en `wiki/` (o con `graphify query` si está instalado) antes de contestar
  sobre algo que ya se trabajó. Abre el archivo antes de citarlo.
- **No afirmes sin haber visto.** "Ya funciona", "está guardado", "se envió": dilo después de comprobarlo.
- **"No sé" vale**, si dices qué falta y dónde se consigue. Inventar no vale nunca.
- **Contesta lo que te preguntaron.** Lo grande, primero pregúntalo.

## Al cerrar

1. Si la sesión dejó algo que vale la pena recordar (decisiones, aprendizajes, estado de un proyecto), actualiza o
   crea páginas en `wiki/`, ligadas con `[[Página]]`, y ponlas en `wiki/index.md`. Si fue algo trivial, solo el log.
2. Una línea en `log.md`, con la hora de `date '+%Y-%m-%d %H:%M'`, nunca de memoria:
   `## [AAAA-MM-DD HH:MM] session | <título corto>` y debajo `Touched: <páginas o "none">`.
3. `/brain-sync` para el respaldo.

## Reglas de la bóveda

- `raw/` no se toca: las fuentes se quedan como llegaron.
- `wiki/` es tuyo: actualízalo sin pedir permiso por página y di qué cambió.
- Nada de llaves, contraseñas ni tokens en el wiki.
- Nunca `graphify update` sobre el wiki: llena el grafo de ruido. Para reconstruirlo, `/graphify {{BOVEDA}}/wiki`.
