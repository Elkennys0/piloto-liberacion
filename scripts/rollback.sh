#!/usr/bin/env bash
# Uso: ./scripts/rollback.sh <staging|production>  (equivale al swap inverso)
set -euo pipefail
ENV="$1"; BASE="deploy/$ENV"
[ -f "$BASE/previous" ] || { echo "No hay versión anterior"; exit 1; }
ACTUAL=$(cat "$BASE/current"); ANTERIOR=$(cat "$BASE/previous")
echo "$ANTERIOR" > "$BASE/current"; echo "$ACTUAL" > "$BASE/previous"
echo "[$(date +%T)] Rollback en $ENV: $ACTUAL -> $ANTERIOR"
