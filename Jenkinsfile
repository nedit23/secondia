pipeline {
    agent any

    tools {
        // Make sure 'Maven' matches the Name configured in Jenkins > Manage Jenkins > Tools
        maven 'Maven'
    }

    stages {
        stage('Checkout Code') {
            steps {
                // Pulls code from the GitHub repo configured in your Jenkins Pipeline job
                checkout scm
            }
        }

        stage('Build & Test') {
            steps {
                sh 'mvn clean package -DskipTests'
            }
        }

        stage('SonarQube Analysis') {
            steps {
                // 'SonarQube' must match the Server Name configured in Jenkins > Manage Jenkins > System
                withSonarQubeEnv('SonarQube') {
                    sh 'mvn sonar:sonar'
                }
            }
        }

        stage('Build Docker Image') {
            steps {
                script {
                    // Builds the Docker image using the Dockerfile in your repo
                    sh 'docker build -t second-app:latest .'
                }
            }
        }
    }
}
