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

        stage('Trivy Security Scan') {
            steps {
                sh '''
                    set -eu

                    version="0.77.0"
                    archive="trivy_${version}_Linux-64bit.tar.gz"
                    checksums="trivy_${version}_checksums.txt"
                    release_url="https://github.com/aquasecurity/trivy/releases/download/v${version}"
                    trivy_dir="${WORKSPACE}/.trivy-${version}"

                    mkdir -p "${trivy_dir}"
                    cd "${trivy_dir}"
                    curl --fail --silent --show-error --location "${release_url}/${archive}" --output "${archive}"
                    curl --fail --silent --show-error --location "${release_url}/${checksums}" --output "${checksums}"

                    awk -v file="${archive}" '$2 == file { print; found = 1 } END { if (!found) exit 1 }' "${checksums}" > "${archive}.sha256"
                    sha256sum --check "${archive}.sha256"
                    tar -xzf "${archive}" trivy

                    ./trivy --version
                    cd "${WORKSPACE}"
                    "${trivy_dir}/trivy" fs \
                        --scanners vuln,misconfig,secret \
                        --timeout 20m \
                        --exit-code 0 \
                        --skip-dirs .git \
                        --skip-dirs Backand/node_modules \
                        --skip-dirs frontend/node_modules \
                        --skip-dirs frontend/dist \
                        --skip-dirs .trivy-${version} \
                        --skip-files .env \
                        --skip-files Backand/.env \
                        --skip-files frontend/.env \
                        .
                '''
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
