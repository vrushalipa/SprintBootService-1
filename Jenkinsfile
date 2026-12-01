pipeline {

    agent any

    environment {

        AWS_REGION = 'us-east-2'
        ACCOUNT_ID = '861023264130'
        REPOSITORY = 'nov_ecr_2026'

        IMAGE_TAG = "${BUILD_NUMBER}"

        IMAGE_URI = "${ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com/${REPOSITORY}:${IMAGE_TAG}"
    }

    stages {

        stage('Checkout') {

            steps {

                git branch: 'master',
                url: 'https://github.com/vrushalipa/SprintBootService-1.git'
            }
        }

        stage('Build Maven') {

            steps {

                sh 'mvn clean package'
            }
        }

        stage('Docker Build') {

            steps {

                sh """
                docker build -t ${REPOSITORY}:${IMAGE_TAG} .
                """
            }
        }

        stage('Login To ECR') {

            steps {

                withCredentials([[
                    $class: 'AmazonWebServicesCredentialsBinding',
                    credentialsId: 'AWS-credentials'
                ]]) {

                    sh """
                    aws ecr get-login-password \
                    --region ${AWS_REGION} | docker login \
                    --username AWS \
                    --password-stdin \
                    ${ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com
                    """
                }
            }
        }

        stage('Push Image To ECR') {

            steps {

                sh """
                docker tag ${REPOSITORY}:${IMAGE_TAG} ${IMAGE_URI}

                docker push ${IMAGE_URI}
                """
            }
        }

        stage('Deploy To EKS') {

            steps {

                withCredentials([[
                    $class: 'AmazonWebServicesCredentialsBinding',
                    credentialsId: 'AWS-credentials'
                ]]) {

                    sh """
                    export KUBECONFIG=/var/lib/jenkins/.kube/config

                    aws sts get-caller-identity

                    kubectl get nodes

                    kubectl apply -f deployment.yaml

                    kubectl apply -f service.yaml

                    kubectl set image deployment/springboot-app \
                    springboot-app=${IMAGE_URI} \
                    -n dev

                    kubectl rollout status deployment/springboot-app -n dev
                    """
                }
            }
        }

        stage('Verify Deployment') {

            steps {

                sh """
                kubectl get deployment -n dev

                kubectl get pods -n dev -o wide

                kubectl get svc -n dev

                kubectl rollout status deployment/springboot-app -n dev
                """
            }
        }
    }

    post {

        always {

            sh '''
            docker image prune -af || true
            '''
        }

        success {

            echo 'Application Successfully Deployed to EKS'
        }

        failure {

            echo 'Deployment Failed'
        }
    }
}
