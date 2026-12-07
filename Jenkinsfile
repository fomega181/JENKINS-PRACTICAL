pipeline {
    agent any

    triggers {
        githubPush()
    }

    stages {
        stage('Build') {
            steps {
                sh 'sh build.sh'
            }
        }

        stage('Test') {
            steps {
                sh 'sh test.sh'
            }
        }

        stage('Deploy') {
            steps {
                sh 'sh deploy.sh'
            }
        }
    }

    post {
        success {
            archiveArtifacts artifacts: 'dist/*'
        }

        failure {
            echo 'Build failed - check the console output'
        }
    }
}
