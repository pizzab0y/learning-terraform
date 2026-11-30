pipeline {
    agent {
        docker {
            image 'hashicorp/terraform:1.17.2'
            args '--entrypoint="" -e HOME=/tmp -v /var/cache/terraform/plugin-cache:/tmp/plugin-cache'
        }
    }

    options {
        disableConcurrentBuilds()
        skipDefaultCheckout(true)
    }

    environment {
        TF_TOKEN_app_eu_terraform_io                   = credentials('hcp-terraform-token')
        AWS_ACCESS_KEY_ID                              = credentials('aws-access-key-id')
        AWS_SECRET_ACCESS_KEY                          = credentials('aws-secret-access-key')
        TF_IN_AUTOMATION                               = 'true'
        TF_PLUGIN_CACHE_DIR                            = '/tmp/plugin-cache'
        TF_PLUGIN_CACHE_MAY_BREAK_DEPENDENCY_LOCK_FILE = 'true'
    }

    stages {
        stage('Checkout & Init') {
            steps {
                checkout([
                    $class: 'GitSCM',
                    branches: scm.branches,
                    extensions: [[$class: 'CloneOption', depth: 1, noTags: true, shallow: true]],
                    userRemoteConfigs: scm.userRemoteConfigs
                ])
                sh 'terraform init -input=false'
                sh 'terraform validate -no-color'
            }
        }

        stage('Plan') {
            steps {
                // Save the exact plan to a file so Apply uses this exact plan
                sh 'terraform plan -no-color -input=false -out=tfplan'
            }
        }

        stage('Apply') {
            // when {
            //     branch 'main'
            // }
            steps {
                // Optional: uncomment the next line if you want a manual "Approve?" button in Jenkins UI!
                // input message: 'Apply this Terraform plan to AWS?', ok: 'Apply'

                sh 'terraform apply -no-color -input=false tfplan'
            }
        }
    }

    post {
        always {
            // Clean up the saved plan file from the Jenkins workspace
            sh 'rm -f tfplan'
        }
    }
}