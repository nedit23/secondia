pipeline {
    agent any

    tools {
        // 1. Must match JDK Name in Manage Jenkins > Tools
        jdk 'JDK17'
        // 2. Must match Maven Name in Manage Jenkins > Tools
        maven 'Maven'
        // 3. Must match Docker Name in Manage Jenkins > Tools (requires 'Docker Pipeline' plugin)
        dockerTool 'Docker'
    }

    environment {
        // UPDATE THIS with your actual Docker Hub username and repository name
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
            sh "docker rmi ${DOCKER_REPO}:${IMAGE_TAG} ${DOCKER_REPO}:latest || true"
        }
    }
}
