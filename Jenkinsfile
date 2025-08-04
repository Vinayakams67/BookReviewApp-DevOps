pipeline {
  agent any
  stages {
    stage('Clone') {
      steps { git 'https://github.com/yourname/BookReviewApp.git' }
    }
    stage('Test') {
      steps { sh 'pytest tests/' }
    }
    stage('Build Image') {
      steps { sh 'docker build -t your_dockerhub/bookreviewapp .' }
    }
    stage('Push Image') {
      steps { sh 'docker push your_dockerhub/bookreviewapp' }
    }
    stage('Deploy to Kubernetes') {
      steps { sh 'kubectl apply -f k8s/' }
    }
  }
}