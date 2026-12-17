pipeline {
    agent any

    tools {
        // Must match the Maven Name configured in Manage Jenkins > Tools
        maven 'Maven'
    }

    environment {
        // 1. UPDATE THIS with your actual Docker Hub username and repository name
        DOCKER_REPO = "your-dockerhub-username/second-app"
        IMAGE_TAG   = "${BUILD_NUMBER}"
    }

    stages {
        stage('1. Checkout Code') {
            steps {
                checkout scm
            }
        }

        stage('2. Maven Build & Test') {
            steps {
                sh 'mvn clean package -DskipTests'
            }
        }

        stage('3. SonarQube Code Analysis') {
            steps {
                // 'SonarQube' must match the Server Name in Manage Jenkins > System
                withSonarQubeEnv('SonarQube') {
                    sh 'mvn sonar:sonar'
                }
            }
        }

        stage('4. Build Docker Image') {
            steps {
                sh "docker build -t ${DOCKER_REPO}:${IMAGE_TAG} -t ${DOCKER_REPO}:latest ."
            }
        }

        stage('5. Push Image to Docker Hub') {
            steps {
                // 'dockerhub-creds' must match the Credential ID in Manage Jenkins > Credentials
                withCredentials([usernamePassword(
                    credentialsId: 'dockerhub-creds',
                    usernameVariable: 'DOCKER_USER',
                    passwordVariable: 'DOCKER_PASS'
                )]) {
                    sh 'echo "$DOCKER_PASS" | docker login -u "$DOCKER_USER" --password-stdin'
                    sh "docker push ${DOCKER_REPO}:${IMAGE_TAG}"
                    sh "docker push ${DOCKER_REPO}:latest"
                    sh 'docker logout'
                }
            }
        }
    }

    post {
        always {
            // Cleans up local Docker images on the Jenkins server to save disk space
            sh "docker rmi ${DOCKER_REPO}:${IMAGE_TAG} ${DOCKER_REPO}:latest || true"
        }
    }
}
