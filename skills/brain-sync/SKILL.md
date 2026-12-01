---
name: brain-sync
description: Respalda la bóveda de Steroids for Claude en git. Busca llaves y contraseñas antes de commitear, hace commit y push. Se usa con /brain-sync y al cerrar sesión, después de la línea del log.
---

# brain-sync

## 1. Buscar secretos (obligatorio)

```bash
cd <bóveda> && grep -rloE 'sk-ant-[a-zA-Z0-9-]{40,}|sk-[A-Za-z0-9]{40,}|AIza[0-9A-Za-z_-]{35}|ghp_[A-Za-z0-9]{36}|github_pat_[A-Za-z0-9_]{40,}|xox[baprs]-[a-zA-Z0-9-]+|AKIA[0-9A-Z]{16}|-----BEGIN [A-Z ]*PRIVATE KEY-----' . --exclude-dir=.git 2>/dev/null
```

Si sale algo, **no se sube nada**: se borra la llave del archivo y se le avisa al usuario cuál era. Si sale vacío,
se sigue.

## 2. Commit y push

```bash
git status --short          # si no hay cambios, termina aquí
git add -A && git commit -m "<título de la sesión, tomado de la última línea del log>"
git push                    # si no hay remoto, el commit local ya es respaldo
```

Si el push falla porque hay cambios de otra computadora: `git pull --rebase` y otra vez `git push`. Nunca
`push --force`.

## 3. Confirmar

Una línea: el hash corto del commit y si llegó al remoto.
