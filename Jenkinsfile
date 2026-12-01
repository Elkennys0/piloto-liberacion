pipeline {
  agent any
  environment { VERSION = "${env.TAG_NAME ?: 'v1.0.0'}" }
  stages {
    stage('Build y pruebas') {
      steps {
        sh 'npm ci && npm test && npm audit --audit-level=high && npm run test:a11y'
        sh 'npm run build'
        archiveArtifacts artifacts: 'dist/**', fingerprint: true
      }
    }
    stage('Staging') {
      steps {
        sh './scripts/deploy.sh staging'
        sh './scripts/smoke.sh staging'
      }
    }
    stage('Aprobación Go/No-Go') {
      steps {
        input message: '¿Liberar a producción?', submitterParameter: 'APROBADOR'
      }
    }
    stage('Producción') {
      steps {
        sh './scripts/deploy.sh production'
        sh './scripts/smoke.sh production'
      }
    }
    stage('Prueba de rollback') {
      steps { sh './scripts/rollback_demo.sh' }
    }
  }
}
