# Steroids for Claude

Claude Code olvida todo al cerrar la sesión. Esto le da memoria: una carpeta (la "bóveda") con un wiki que Claude
mantiene solo, un log de cada sesión y un respaldo en git. Cada sesión nueva empieza leyendo lo que dejó la anterior.

Es el patrón de wiki para modelos de Andrej Karpathy, con un ritual corto para abrir y cerrar sesión.

## Instalar (Mac o Linux, 5 minutos)

Necesitas Claude Code, git y python3.

```bash
git clone https://github.com/DanielCvz1/steroids-for-claude.git
cd steroids-for-claude
bash install.sh
```

El instalador pregunta antes de cada paso y respalda lo que toca:

1. Crea la bóveda en `~/ClaudeBrain` (o donde le digas): `raw/`, `wiki/`, `wiki/index.md`, `log.md`.
2. Copia dos skills a `~/.claude/skills/`: `brain` (abrir, ingerir y cerrar) y `brain-sync` (respaldo en git).
3. Agrega las reglas a `~/.claude/CLAUDE.md`, con copia del archivo original.
4. Opcional: instala [graphify](https://github.com/Graphify-Labs/graphify) para buscar en el wiki como grafo.

## Usar

En Claude Code:

| Dices | Pasa |
|---|---|
| `abre sesión` | Lee el índice y el log, y te dice en qué se quedó |
| `ingiere raw/<archivo>` | Lee la fuente completa y la reparte en páginas del wiki con ligas |
| `cierra sesión` | Actualiza el wiki, escribe la línea del log y hace el respaldo |

Abre la bóveda en [Obsidian](https://obsidian.md) para ver el wiki con sus ligas.

## Para el respaldo

La bóveda es un repo de git. Créale un repo **privado** en GitHub y conéctalo:

```bash
cd ~/ClaudeBrain
git remote add origin https://github.com/<tu-usuario>/<tu-boveda>.git
git push -u origin main
```

Antes de cada respaldo, Claude busca llaves y contraseñas en el wiki. Si encuentra una, no sube nada.

## Las reglas que agrega

Están en `claude-block.md`. En corto: el wiki antes que adivinar, no afirmar sin haber visto, "no sé" vale, nada
inventado, y cerrar cada sesión con su línea en el log.
