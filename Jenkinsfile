pipeline {
    agent any

    tools {
        nodejs 'NodeJS-20'
    }

    options {
        skipDefaultCheckout(true)
        timestamps()
        disableConcurrentBuilds()
    }

    stages {
        stage('Checkout') {
            steps {
                checkout([
                    $class: 'GitSCM',
                    branches: [[name: '*/main']],
                    userRemoteConfigs: [[
                        url: 'https://github.com/rishikant0/UberGo.git'
                    ]],
                    extensions: [
                        [$class: 'CloneOption',
                         shallow: true,
                         depth: 1,
                         noTags: true,
                         timeout: 20]
                    ]
                ])
            }
        }

        stage('Frontend Dependencies') {
            steps {
                dir('frontend') {
                    sh 'npm ci'
                }
            }
        }

        stage('Frontend Lint') {
            steps {
                dir('frontend') {
                    sh 'npm run lint'
                }
            }
        }

        stage('Frontend Build') {
            steps {
                dir('frontend') {
                    sh 'npm run build'
                }
            }
        }

        stage('Backend Dependencies') {
            steps {
                dir('Backand') {
                    sh 'npm ci'
                }
            }
        }

                stage('SonarQube Analysis') {
            steps {
                script {
                    def scannerHome = tool 'SonarScanner'

                    withSonarQubeEnv('SonarQube-UberGo') {
                        sh """
                            "${scannerHome}/bin/sonar-scanner" \
                            -Dsonar.projectKey=UberGo \
                            -Dsonar.projectName=UberGo \
                            -Dsonar.sources=frontend,Backand \
                            -Dsonar.exclusions='**/node_modules/**,**/dist/**,**/build/**,**/coverage/**' \
                            -Dsonar.sourceEncoding=UTF-8
                        """
                    }
                }
            }
        }
    }

    post {
        success {
            echo 'UberGo CI Pipeline completed successfully!'
        }
        failure {
            echo 'UberGo CI Pipeline failed. Check the stage logs.'
        }
    }
}
