pipeline {
    agent any
    stages {
        stage('Recuperation du code') {
            steps {
                echo 'Recuperation du projet depuis GitHub'
                checkout scm
            }
        }
        stage('Construction de l image Docker') {
            steps {
                echo 'Construction de l image Docker'
                sh 'docker build -t projet-devops:latest .'
            }
        }
        stage('Deploiement Docker') {
            steps {
                echo 'Suppression de l ancienne version'
                sh 'docker rm -f projet-devops-container || true'
                echo 'Lancement de la nouvelle version'
                sh 'docker run -d --name projet-devops-container -p 8083:80 projet-devops:latest'
            }
        }
        }
        post {
            success {
                echo 'Deploiement termine avec succes !'
            }
            failure {
                echo 'Une erreur est survenue dans le pipeline.'
            }
    }

}