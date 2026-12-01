# Kit de pilotos - Caso U4-T3-C04
App sintética + scripts compartidos por GitHub Actions, GitLab CI/CD y Jenkins.
Prueba local: npm ci && npm test && npm run test:a11y && VERSION=v1.0.0 npm run build && ./scripts/deploy.sh staging && ./scripts/smoke.sh staging && ./scripts/rollback_demo.sh
Liberar: crear una etiqueta (git tag v1.0.0 && git push origin v1.0.0).
