pipeline {
    agent {
        kubernetes {
            yaml '''
apiVersion: v1
kind: Pod
spec:
  serviceAccountName: jenkins-sa
  containers:
  - name: kaniko
    image: gcr.io/kaniko-project/executor:debug
    command:
    - sleep
    args:
    - "9999999"
    volumeMounts:
    - name: kaniko-secret
      mountPath: /kaniko/.docker
  - name: git
    image: alpine/git:latest
    command:
    - sleep
    args:
    - "9999999"
  volumes:
  - name: kaniko-secret
    projected:
      sources: []
'''
        }
    }

    environment {
        AWS_ACCOUNT_ID = "123456789012"
        AWS_REGION     = "us-west-2"
        ECR_REPO       = "django-app"
        IMAGE_TAG      = "${env.BUILD_NUMBER}"
        GIT_REPO       = "https://github.com/NotJod563/infra.git"
        GIT_BRANCH     = "main"
    }

    stages {
        stage('Build & Push') {
            steps {
                container('kaniko') {
                    sh """
                        /kaniko/executor \
                          --context=dir:///home/jenkins/agent/workspace/${env.JOB_NAME} \
                          --dockerfile=Dockerfile \
                          --destination=${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com/${ECR_REPO}:${IMAGE_TAG} \
                          --destination=${AWS_ACCOUNT_ID}.dkr.ecr.${AWS_REGION}.amazonaws.com/${ECR_REPO}:latest
                    """
                }
            }
        }

        stage('Update Helm Chart Tag') {
            steps {
                container('git') {
                    withCredentials([usernamePassword(credentialsId: 'github-token', usernameVariable: 'GIT_USER', passwordVariable: 'GIT_PASS')]) {
                        sh """
                            git clone https://\${GIT_USER}:\${GIT_PASS}@github.com/NotJod563/infra.git /tmp/infra
                            cd /tmp/infra
                            sed -i 's|tag:.*|tag: "${IMAGE_TAG}"|' charts/django-app/values.yaml
                            git config user.email "jenkins@ci.local"
                            git config user.name "Jenkins CI"
                            git add .
                            git commit -m "Update image tag to ${IMAGE_TAG}" || echo "No changes"
                            git push origin ${GIT_BRANCH}
                        """
                    }
                }
            }
        }
    }

    post {
        success {
            echo "Pipeline completed successfully! Image tag: ${IMAGE_TAG}"
        }
        failure {
            echo "Pipeline failed!"
        }
    }
}

