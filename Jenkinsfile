
pipeline {
    agent any

    parameters {
        choice(
            name: 'ENVIRONMENT',
            choices: ['dev', 'stg', 'prod'],
            description: 'Select Terraform environment'
        )
    }

    environment {
        AWS_DEFAULT_REGION = 'eu-central-1'
        TF_IN_AUTOMATION = 'true'
    }

    stages {

        stage('Install Tools') {
            steps {
                sh '''
                    set -e

                    mkdir -p $WORKSPACE/bin
                    export PATH="$WORKSPACE/bin:$PATH"

                    if ! command -v terraform >/dev/null 2>&1; then
                        echo "Installing Terraform..."
                        TERRAFORM_VERSION="1.14.3"

                        curl -fsSLo terraform.zip \
                          "https://releases.hashicorp.com/terraform/${TERRAFORM_VERSION}/terraform_${TERRAFORM_VERSION}_linux_amd64.zip"

                        unzip -o terraform.zip -d "$WORKSPACE/bin"
                        rm terraform.zip
                    fi

                    terraform version
                '''
            }
        }

        stage('Checkout') {
            steps {
                git branch: 'main',
                    url: 'https://github.com/sherouqabdo163/Jenkins-terraform.git'
            }
        }

        stage('Terraform Init') {
            steps {
                withCredentials([
                    usernamePassword(
                        credentialsId: 'aws-terraform-creds',
                        usernameVariable: 'AWS_ACCESS_KEY_ID',
                        passwordVariable: 'AWS_SECRET_ACCESS_KEY'
                    )
                ]) {
                    sh '''
                        export PATH="$WORKSPACE/bin:$PATH"
                        terraform init
                    '''
                }
            }
        }

        stage('Terraform Validate') {
            steps {
                sh '''
                    export PATH="$WORKSPACE/bin:$PATH"
                    terraform validate
                '''
            }
        }

        stage('Terraform Plan') {
            steps {
                withCredentials([
                    usernamePassword(
                        credentialsId: 'aws-terraform-creds',
                        usernameVariable: 'AWS_ACCESS_KEY_ID',
                        passwordVariable: 'AWS_SECRET_ACCESS_KEY'
                    )
                ]) {
                    sh """
                        export PATH="$WORKSPACE/bin:$PATH"
                        terraform plan -var-file=${params.ENVIRONMENT}.tfvars -out=tfplan
                    """
                }
            }
        }

        stage('Approval') {
            steps {
                input message: "Approve Terraform Apply for ${params.ENVIRONMENT}?",
                      ok: 'Approve'
            }
        }

        stage('Terraform Apply') {
            steps {
                withCredentials([
                    usernamePassword(
                        credentialsId: 'aws-terraform-creds',
                        usernameVariable: 'AWS_ACCESS_KEY_ID',
                        passwordVariable: 'AWS_SECRET_ACCESS_KEY'
                    )
                ]) {
                    sh '''
                        export PATH="$WORKSPACE/bin:$PATH"
                        terraform apply -auto-approve tfplan
                    '''
                }
            }
        }
    }

    post {
        success {
            echo 'Terraform pipeline completed successfully!'
        }

        failure {
            echo 'Terraform pipeline failed!'
        }
    }
}
