#!/usr/bin/env bash
# Prueba P-06: despliega dos versiones, revierte y mide el tiempo hasta pasar los smoke tests.
set -euo pipefail
for V in v1.0.0 v1.1.0; do VERSION=$V node scripts/build.js; ./scripts/deploy.sh production; done
INICIO=$(date +%s)
./scripts/rollback.sh production
./scripts/smoke.sh production
FIN=$(date +%s)
echo "Tiempo de rollback: $((FIN-INICIO)) s"
