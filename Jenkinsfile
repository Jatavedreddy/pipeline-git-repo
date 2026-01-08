pipeline {
    agent any
    tools {
        jdk 'jdk11'
    }
    stages {
        stage('Build') {
            steps {
                echo 'Building application...'
                // THIS LINE FIXES THE ERROR:
                sh 'chmod +x build.sh'
                sh './build.sh'
            }
        }
        stage('Test') {
            steps {
                echo 'Running tests...'
                sh 'java -cp src/main/java com.example.HelloDevOps'
            }
        }
        stage('Archive') {
            steps {
                archiveArtifacts artifacts: 'app.jar', fingerprint: true
            }
        }
    }
}
