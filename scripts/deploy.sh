#!/usr/bin/env bash
# Uso: ./scripts/deploy.sh <staging|production>
# Simula las ranuras de Azure: guarda la versión actual y la anterior de cada entorno.
set -euo pipefail
ENV="$1"; BASE="deploy/$ENV"
VERSION=$(grep -o 'Versión: [^<]*' dist/index.html | sed 's/Versión: //')
mkdir -p "$BASE/releases/$VERSION"
cp -r dist/. "$BASE/releases/$VERSION/"
[ -f "$BASE/current" ] && cp "$BASE/current" "$BASE/previous"
echo "$VERSION" > "$BASE/current"
echo "[$(date +%T)] Desplegado $VERSION en $ENV"
