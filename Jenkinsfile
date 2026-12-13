pipeline
{
    agent any
    
    environment {
        
        IMAGE_NAME= "apache-cicd-new"
        HARBOR_URL= "10.0.0.41:8081"
        HARBOR_PROJECT= "apache-cicd-new"
    }
    
    stages {
        
        stage('checkout scm'){
            steps {
                
                echo "checking out scm"
                checkout scm
            }
        }
        
        stage('verify source code'){
            
            steps{
                
                sh '''
                    echo "verifying source code"
                    ls -l
                    pwd
                    test -f Dockerfile
                    test -f apache/html/index.html
                    '''
            }
        }
        
        stage('build image and tag')
        {
            steps{
                sh '''
                docker build -t ${IMAGE_NAME}:${BUILD_NUMBER} .
                docker tag ${IMAGE_NAME}:${BUILD_NUMBER} ${HARBOR_URL}/${HARBOR_PROJECT}/${IMAGE_NAME}:latest

               docker tag ${IMAGE_NAME}:${BUILD_NUMBER} ${HARBOR_URL}/${HARBOR_PROJECT}/${IMAGE_NAME}:${BUILD_NUMBER}
                '''
            }
        }


        stage('harbor login')
      {
        steps {
           withCredentials([
            usernamePassword(
                credentialsId: 'harbor-admin',
                usernameVariable: 'HARBOR_USERNAME',
                passwordVariable: 'HARBOR_PASSWORD'
                )
            ]){
                sh '''
                
                
               echo "$HARBOR_PASSWORD" | docker login "$HARBOR_URL" -u "$HARBOR_USERNAME" --password-stdin
                '''
                
            }
        
    }
}


     stage('push into harbor')
   {
    steps {
        sh '''
        docker push ${HARBOR_URL}/${HARBOR_PROJECT}/${IMAGE_NAME}:${BUILD_NUMBER}
        docker push ${HARBOR_URL}/${HARBOR_PROJECT}/${IMAGE_NAME}:latest
        
        '''   
    }
    
    
}


stage('pull from harbor')
{
    
    steps {
       sh ''' 
         docker pull ${HARBOR_URL}/${HARBOR_PROJECT}/${IMAGE_NAME}:${BUILD_NUMBER}
        docker pull ${HARBOR_URL}/${HARBOR_PROJECT}/${IMAGE_NAME}:latest
'''
    }
}

stage('deploy container')
{
    steps{
    sh '''
    docker rm -f apache-cicd-cont || true
    docker run -d --name apache-cicd-cont --restart unless-stopped -p 18089:80 ${HARBOR_URL}/${HARBOR_PROJECT}/${IMAGE_NAME}:${BUILD_NUMBER}
    '''
    }
}
    }
    
    
}
