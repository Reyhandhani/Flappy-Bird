pipeline {
  agent any
  environment {
    IMAGE_NAME = 'reyhandhani11/flappy-bird-game'
    REGISTRY_CREDENTIALS = 'dockerhub-credentials'   // ID credential di Jenkins
  }
  stages {
    stage('Checkout') {
      steps { checkout scm }
    }
    stage('Docker Build') {
      steps {
        bat "docker build -t ${env.IMAGE_NAME}:${BUILD_NUMBER} ."
      }
    }
    stage('Push to Docker Hub') {
      steps {
        withCredentials([usernamePassword(
          credentialsId: env.REGISTRY_CREDENTIALS,
          usernameVariable: 'USER',
          passwordVariable: 'PASS'
        )]) {
          bat "docker login -u %USER% -p %PASS%"
          bat "docker push ${env.IMAGE_NAME}:${BUILD_NUMBER}"
          bat "docker tag ${env.IMAGE_NAME}:${BUILD_NUMBER} ${env.IMAGE_NAME}:latest"
          bat "docker push ${env.IMAGE_NAME}:latest"
          bat "docker logout"
        }
      }
    }
  }
  post {
    always { echo 'Pipeline selesai.' }
  }
}
