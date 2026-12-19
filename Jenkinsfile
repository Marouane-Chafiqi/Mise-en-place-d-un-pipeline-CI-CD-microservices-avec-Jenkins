// Pipeline CI/CD : clone -> build + Sonar (parallele) -> Docker Compose
// Marche sur Windows (bat) ET Linux (sh) grace au helper run()

def run(String cmd) {
    if (isUnix()) { sh cmd } else { bat cmd }
}

pipeline {
    agent any

    tools {
        maven 'maven'          // nom EXACT de l'installation Maven (Manage Jenkins > Tools)
    }

    stages {

        stage('Cloner le depot') {
            steps {
                echo 'Clonage du depot GitHub...'
                git branch: 'main', url: 'https://github.com/lachgar/jenkins2.git'
            }
        }

        stage('Build and SonarQube Analysis') {
            parallel {

                stage('Car Service') {
                    stages {
                        stage('Build Car') {
                            steps {
                                dir('car') { run 'mvn clean install -DskipTests' }
                            }
                        }
                        stage('Sonar Car') {
                            steps {
                                dir('car') {
                                    withSonarQubeEnv('SonarQube-Car') {
                                        run 'mvn clean verify sonar:sonar -Dsonar.projectKey=car -Dsonar.projectName=car -DskipTests'
                                    }
                                }
                            }
                        }
                    }
                }

                stage('Client Service') {
                    stages {
                        stage('Build Client') {
                            steps {
                                dir('client') { run 'mvn clean install -DskipTests' }
                            }
                        }
                        stage('Sonar Client') {
                            steps {
                                dir('client') {
                                    withSonarQubeEnv('SonarQube-Client') {
                                        run 'mvn clean verify sonar:sonar -Dsonar.projectKey=client -Dsonar.projectName=client -DskipTests'
                                    }
                                }
                            }
                        }
                    }
                }

                stage('Gateway Service') {
                    steps {
                        dir('gateway') { run 'mvn clean install -DskipTests' }
                    }
                }

                stage('Eureka Server') {
                    steps {
                        dir('server_eureka') { run 'mvn clean install -DskipTests' }
                    }
                }
            }
        }

        stage('Docker Compose') {
            steps {
                dir('deploy') {
                    echo 'Deploiement des conteneurs...'
                    run 'docker compose up -d --build'
                }
            }
        }
    }

    post {
        success { echo 'Pipeline OK' }
        failure { echo 'Pipeline KO : lire la 1ere erreur dans Console Output' }
    }
}
