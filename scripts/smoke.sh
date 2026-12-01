#!/usr/bin/env bash
# Uso: ./scripts/smoke.sh <staging|production>
set -euo pipefail
ENV="$1"; BASE="deploy/$ENV"
VERSION=$(cat "$BASE/current")
grep -q "Portal sintético" "$BASE/releases/$VERSION/index.html"
grep -q "Versión: $VERSION" "$BASE/releases/$VERSION/index.html"
echo "Smoke tests OK en $ENV ($VERSION)"
