pipeline {
    agent any
    stages {
        stage('Checkout') {
            steps { checkout scm }
        }
        stage('Build Image') {
            steps {
                sh 'docker build -t vertex-studio:${BUILD_NUMBER} .'
                sh 'docker tag vertex-studio:${BUILD_NUMBER} vertex-studio:latest'
            }
        }
        stage('Deploy') {
            steps {
                sh '''
                    docker rm -f vertex-website || true
                    docker run -d --name vertex-website --restart unless-stopped -p 8000:80 vertex-studio:latest
                '''
            }
        }
        stage('Verify') {
            steps {
                sh 'sleep 3'
                sh 'curl --fail http://localhost:8000/ > /dev/null'
                sh 'docker ps --filter name=vertex-website'
            }
        }
    }
    post {
        success { echo 'Vertex website deployed. Open http://YOUR_EC2_PUBLIC_IP:8000' }
        failure { echo 'Deployment failed. Check console output.' }
    }
}
