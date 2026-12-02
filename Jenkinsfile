pipeline {
    agent any

    environment {
        // TODO: set these to your server IPs (from terraform output)
        SERVERS = "UBUNTU_IP RHEL_IP"
        SSH_CRED = "log-cleanup-ssh-key"   // Jenkins credential ID
    }

    stages {
        stage('Lint') {
            steps {
                sh 'shellcheck scripts/log_cleanup.sh tests/make_fake_logs.sh'
            }
        }

        stage('Test') {
            steps {
                sh '''
                  chmod +x tests/make_fake_logs.sh scripts/log_cleanup.sh
                  ./tests/make_fake_logs.sh /tmp/fake-logs
                  LOG_DIRS=/tmp/fake-logs ./scripts/log_cleanup.sh --dry-run
                '''
                // TODO: also run it for real on /tmp/fake-logs and check results
            }
        }

        stage('Deploy') {
            when { branch 'main' }   // only deploy from main
            steps {
                sshagent([env.SSH_CRED]) {
                    // TODO: for each server:
                    //   scp the script to /usr/local/bin/
                    //   scp the systemd files to /etc/systemd/system/
                    //   ssh: systemctl daemon-reload && systemctl enable --now log-cleanup.timer
                    // Note: Ubuntu user = ubuntu, RHEL user = ec2-user
                    sh 'echo "deploy steps go here"'
                }
            }
        }
    }

    post {
        always { sh 'rm -rf /tmp/fake-logs' }
    }
}
