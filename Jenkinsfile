pipeline {
    agent any
    parameters {
        string(name: 'GREETING', defaultValue: 'Hello', description: 'The greeting message')
        choice(name: 'BRANCH', choices: ['master', 'dev'], description: 'Branch to build')
        booleanParam(name: 'DEPLOY', defaultValue: true, description: 'Czy uruchomić etap wdrożenia?')
    }
    stages {
        stage('Checkout') {
            steps {
                dir('TimeRiddle') {
                    git url: 'https://github.com/PeterPorzuczek/TimeRiddle.git', branch: 'master'
                    sh 'git rev-parse HEAD'
                }
            }
        }
        stage('Example') {
            steps {
                echo "${params.GREETING}, we are building the ${params.BRANCH} branch."
            }
        }
        stage('Build') { steps { echo 'Budowanie aplikacji...' } }
        stage('Test') { steps { echo 'Testowanie aplikacji...' } }
        stage('Deploy') {
            when { expression { params.DEPLOY } }
            steps { echo 'Wdrażanie aplikacji...' }
        }
    }
}
