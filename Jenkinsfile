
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
        AWS_REGION = 'eu-central-1'
        TF_IN_AUTOMATION = 'true'
    }

    stages {

        stage('Checkout') {
            steps {
                git branch: 'main',
                    url: 'https://github.com/sherouqabdo163/Jenkins-terraform.git'
            }
        }

        stage('Install Tools') {
            steps {
                sh '''
                    set -e

                    mkdir -p "$WORKSPACE/bin"
                    cd "$WORKSPACE"

                    echo "Installing Terraform..."

                    TERRAFORM_VERSION="1.14.3"

                    if ! command -v terraform >/dev/null 2>&1; then
                        curl -fsSLo terraform.zip \
                          "https://releases.hashicorp.com/terraform/${TERRAFORM_VERSION}/terraform_${TERRAFORM_VERSION}_linux_amd64.zip"

                        unzip -o terraform.zip -d "$WORKSPACE/bin"
                        rm terraform.zip
                    fi

                    echo "Installing AWS CLI..."

                    if ! command -v aws >/dev/null 2>&1; then
                        curl -fsSLo awscliv2.zip \
                          "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip"

                        unzip -oq awscliv2.zip -d "$WORKSPACE"

                        "$WORKSPACE/aws/install" \
                          --install-dir "$WORKSPACE/aws-cli" \
                          --bin-dir "$WORKSPACE/bin" \
                          --update

                        rm -rf "$WORKSPACE/aws" "$WORKSPACE/awscliv2.zip"
                    fi

                    echo "Checking installed tools..."

                    export PATH="$WORKSPACE/bin:$PATH"

                    terraform version
                    aws --version
                '''
            }
        }

        stage('Test AWS Connection') {
            steps {
                withCredentials([
                    usernamePassword(
                        credentialsId: 'aws-terraform-creds',
                        usernameVariable: 'AWS_ACCESS_KEY_ID',
                        passwordVariable: 'AWS_SECRET_ACCESS_KEY'
                    )
                ]) {
                    sh '''
                        set -e
                        export PATH="$WORKSPACE/bin:$PATH"

                        aws sts get-caller-identity
                    '''
                }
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
                        set -e
                        export PATH="$WORKSPACE/bin:$PATH"

                        terraform init
                    '''
                }
            }
        }

        stage('Terraform Validate') {
            steps {
                sh '''
                    set -e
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
                    sh '''
                        set -e
                        export PATH="$WORKSPACE/bin:$PATH"

                        terraform plan \
                          -var-file="${ENVIRONMENT}.tfvars" \
                          -out=tfplan
                    '''
                }
            }
        }

        stage('Approval') {
            steps {
                input(
                    message: "Approve Terraform Apply for ${params.ENVIRONMENT}?",
                    ok: 'Approve'
                )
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
                        set -e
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

        aborted {
            echo 'Terraform pipeline was aborted!'
        }
    }
}
