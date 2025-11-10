pipeline {
    agent any

    environment {
        // Terraform binary (ensure Jenkins user has this in PATH)
        TERRAFORM = "terraform"
    }

    stages {
        stage('Checkout Code') {
            steps {
                echo "🔄 Checking out repository..."
                // Clone your GitHub repository into the Jenkins workspace
                git branch: 'master',
                    url: 'https://github.com/bbandi26/jenkins-tf.git'

                echo "📂 Listing workspace contents..."
                sh 'pwd && ls -la'
            }
        }

        stage('Verify Environment') {
            steps {
                echo "🧠 Checking environment details..."
                sh '''
                    whoami
                    pwd
                    which terraform || echo "Terraform not found in PATH"
                    terraform -version || echo "Terraform not installed"
                '''
            }
        }

        stage('Terraform Init') {
            steps {
                echo "🚀 Initializing Terraform..."
                sh '''
                    ${TERRAFORM} init -input=false
                '''
            }
        }

        stage('Terraform Validate') {
            steps {
                echo "🧩 Validating Terraform configuration..."
                sh '''
                    ${TERRAFORM} validate
                '''
            }
        }

        stage('Terraform Plan') {
            steps {
                echo "📝 Generating Terraform plan..."
                sh '''
                    ${TERRAFORM} plan -input=false -out=tfplan
                '''
            }
        }

        stage('Manual Approval') {
            steps {
                input message: 'Do you want to apply these Terraform changes?', ok: 'Apply Now'
            }
        }

        stage('Terraform Apply') {
            steps {
                echo "⚡ Applying Terraform plan..."
                sh '''
                    ${TERRAFORM} apply -auto-approve tfplan
                '''
            }
        }
    }

    post {
        success {
            echo "✅ Terraform deployment completed successfully!"
        }
        failure {
            echo "❌ Terraform pipeline failed. Check logs for details."
        }
    }
}
