// Builds the migration image and pushes it to the registry.
// It never runs Liquibase and never talks to a database.
pipeline {
    agent any

    environment {
        // TAG_NAME is set by Jenkins when it builds a Git tag, for example v0.3.1
        IMAGE = "localhost:5001/library-migration:${env.TAG_NAME}"
    }

    // Jenkins adds a first stage by itself: "Checkout SCM" (it downloads this repo)
    stages {
        stage('Build image') {
            when { buildingTag() }
            steps {
                sh 'docker build -t "$IMAGE" .'
                sh 'docker push "$IMAGE"'
            }
        }
    }

    // Jenkins shows this part as "Post Actions"
    post {
        success {
            echo "OK: ${env.IMAGE} is in the registry. Next: change image.tag in helm-repo."
        }
        failure {
            echo "FAILED: ${env.IMAGE} was not released. Read the log above."
        }
    }
}
