@Library("shared-library") _
pipeline {
    agent {label "worker"}
 stages {
     stage('Hello'){
         steps{
             script{
                 shared()
             }
         }
     }        
     stage('Pull') {
            steps {
                echo "Cloning git repo"
                git url: "https://github.com/shoaib492/jenkins-pipeline.git", branch:"main"
                echo "Repo cloned successfully"
            }
        }
        stage('Build') {
            steps {
                echo "Building image from Dockerfile"
                sh "docker build -t frontend-image ."
                echo "Image built successfully"
            }
        }
        stage('Push') {
            steps {
                echo "Pushing application image to docker hub" 
                              withCredentials([usernamePassword(
                    credentialsId:"dockercred",
                    usernameVariable:"dockeruser", 
                    passwordVariable:"dockerpass")]){
                sh 'echo $dockerpass | docker login -u $dockeruser --password-stdin'
                sh "docker image tag frontend-image ${env.dockeruser}/jenkins-image:latest"
                sh "docker push ${env.dockeruser}/jenkins-image:latest"
                    }
        }
        }
        stage('Deploy') {
           steps{
                echo "deploying application to production"
                sh "docker run -d -p 55:80 shoaibmangalgiri/jenkins-image:latest"
                echo "Application deployed successfully"
            }
        }
    }
}
