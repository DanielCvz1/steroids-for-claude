---
name: brain
description: Memoria de Claude en la bóveda (Steroids for Claude). Úsalo para abrir sesión ("abre sesión", "en qué nos quedamos"), para ingerir una fuente de raw/ al wiki ("ingiere ...") y para cerrar sesión ("cierra sesión", "guarda todo").
---

# brain

La bóveda está en la ruta del bloque `# Steroids for Claude` de `~/.claude/CLAUDE.md`.

## Abrir sesión

1. `git pull --rebase` en la bóveda si tiene remoto.
2. Lee `wiki/index.md` y las últimas 10 líneas de `log.md`.
3. Resume en 3 a 5 líneas: en qué se quedó, qué estaba pendiente.

## Ingerir una fuente

1. La fuente va en `raw/` y no se modifica.
2. Léela completa.
3. Dale al usuario 5 a 10 puntos clave.
4. Crea o actualiza de 3 a 10 páginas en `wiki/`, con frontmatter (`date`, `sources`, `tags`) y ligas `[[...]]`
   entre ellas. Páginas cortas están bien; lo que importa son las ligas.
5. Agrega las páginas nuevas a `wiki/index.md` con una línea cada una.
6. Si algo contradice una página existente, márcalo (`> Contradice: ...`) y díselo al usuario.
7. Línea en `log.md`: `## [AAAA-MM-DD HH:MM] ingest | <título>` con la hora de `date`.

## Cerrar sesión

1. Lo que valga la pena recordar, al wiki (páginas, ligas e índice). Si fue trivial, solo el log.
2. Línea en `log.md` con la hora de `date '+%Y-%m-%d %H:%M'`: `## [...] session | <título>` y `Touched: ...`.
3. `/brain-sync`.
4. Dile al usuario qué quedó guardado y qué quedó pendiente.
