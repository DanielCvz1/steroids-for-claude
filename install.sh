#!/usr/bin/env bash
# Steroids for Claude: instalador. Pregunta antes de cada paso y no sobreescribe nada sin respaldo.
# Sin preguntas: STEROIDS_SI=1 STEROIDS_BOVEDA=~/ClaudeBrain [STEROIDS_GRAPHIFY=1] bash install.sh
set -euo pipefail

AQUI="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SELLO="$(date +%Y%m%d-%H%M%S)"

si() {
  if [ "${STEROIDS_SI:-0}" = "1" ]; then return 0; fi
  local r; read -r -p "$1 [s/N]: " r; [[ "$r" =~ ^[sSyY] ]]
}

for c in git python3; do command -v "$c" >/dev/null || { echo "falta $c"; exit 1; }; done

if [ -n "${STEROIDS_BOVEDA:-}" ]; then BOVEDA="$STEROIDS_BOVEDA"
elif [ "${STEROIDS_SI:-0}" = "1" ]; then BOVEDA="$HOME/ClaudeBrain"
else read -r -p "¿Dónde va la bóveda? [$HOME/ClaudeBrain]: " BOVEDA; BOVEDA="${BOVEDA:-$HOME/ClaudeBrain}"; fi
BOVEDA="${BOVEDA/#\~/$HOME}"

echo "1. Bóveda en $BOVEDA"
if si "¿Crearla (lo que ya exista no se toca)?"; then
  mkdir -p "$BOVEDA"
  (cd "$AQUI/plantilla" && find . -type f) | while read -r f; do
    if [ ! -e "$BOVEDA/$f" ]; then mkdir -p "$(dirname "$BOVEDA/$f")"; cp "$AQUI/plantilla/$f" "$BOVEDA/$f"; fi
  done
  [ -d "$BOVEDA/.git" ] || git -C "$BOVEDA" init -q -b main
  echo "lista"
fi

echo "2. Skills brain y brain-sync"
if si "¿Copiarlos a ~/.claude/skills?"; then
  mkdir -p "$HOME/.claude/skills"
  for s in brain brain-sync; do
    [ -d "$HOME/.claude/skills/$s" ] && mv "$HOME/.claude/skills/$s" "$HOME/.claude/skills/$s.bak-$SELLO"
    cp -R "$AQUI/skills/$s" "$HOME/.claude/skills/$s"
  done
  echo "copiados"
fi

echo "3. Reglas en ~/.claude/CLAUDE.md"
MD="$HOME/.claude/CLAUDE.md"
if [ -f "$MD" ] && grep -qx '# Steroids for Claude' "$MD"; then
  echo "ya estaban"
elif si "¿Agregarlas (con copia del CLAUDE.md actual)?"; then
  mkdir -p "$HOME/.claude"
  [ -f "$MD" ] && cp "$MD" "$MD.bak-$SELLO" && echo "respaldo: CLAUDE.md.bak-$SELLO"
  { [ -s "$MD" ] && printf '\n\n'; sed "s|{{BOVEDA}}|$BOVEDA|g" "$AQUI/claude-block.md"; } >> "$MD"
  echo "agregadas"
fi

echo "4. graphify (opcional: buscar en el wiki como grafo)"
if [ "${STEROIDS_SI:-0}" = "1" ] && [ "${STEROIDS_GRAPHIFY:-0}" != "1" ]; then
  echo "saltado"
elif command -v graphify >/dev/null; then
  echo "ya instalado"
elif { [ "${STEROIDS_GRAPHIFY:-0}" = "1" ]; } || si "¿Instalarlo con uv (uv tool install graphifyy==0.9.67)?"; then
  if command -v uv >/dev/null; then uv tool install "graphifyy==0.9.67"; else echo "falta uv: https://docs.astral.sh/uv/"; fi
fi

echo
echo "Listo. Abre Claude Code y di: abre sesión."
echo "Para el respaldo, conecta la bóveda a un repo PRIVADO (ver README)."
