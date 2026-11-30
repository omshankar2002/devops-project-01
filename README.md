# End-to-End CI/CD Pipeline using Jenkins, Docker, Docker Hub & GitHub Webhooks



This project demonstrates the implementation of an automated CI/CD pipeline using Jenkins, Docker, Docker Hub, and GitHub Webhooks.

The main objective is to automate the application build and delivery process whenever new code is pushed to the GitHub repository.

Jenkins automatically detects changes through GitHub Webhooks, checks out the latest source code, installs dependencies, validates JavaScript syntax, builds a Docker image, and pushes the image to Docker Hub.

This project helped me understand how CI/CD automation works in a practical DevOps environment using AWS EC2.

## Architecture

```text
             Developer
                 |
                 |
             Git Push
                 |
                 v
          GitHub Repository
                 |
                 |
           GitHub Webhook
                 |
                 v
          Jenkins Server
             (AWS EC2)
                 |
                 v
          Checkout Source
                 |
                 v
        Install Dependencies
                 |
                 v
        Code Syntax Validation
                 |
                 v
          Docker Build
                 |
                 v
          Docker Image
                 |
                 v
             Docker Hub
                 |
                 v
       Published Docker Image
```

## Technologies Used

| Technology | Purpose |
|---|---|
| AWS EC2 | Hosting Jenkins server |
| Ubuntu | Server operating system |
| Git | Version control |
| GitHub | Source code repository |
| GitHub Webhooks | Automatic pipeline triggering |
| Jenkins | CI/CD automation |
| Docker | Containerization |
| Docker Hub | Docker image registry |
| Node.js | Application runtime |
| npm | Dependency management |

## Project Features

- Automated CI/CD pipeline using Jenkins.
- GitHub repository integration.
- Automatic Jenkins pipeline triggering using GitHub Webhooks.
- Automated dependency installation using npm.
- JavaScript syntax validation.
- Docker image creation.
- Automated Docker image publishing to Docker Hub.
- Version-based Docker image tagging using Jenkins build numbers.
- Latest image tag maintained automatically.
- Jenkins pipeline success and failure notifications in the build console.

## Repository Structure

```text
devops-project-01/
│
├── Dockerfile
├── .dockerignore
├── Jenkinsfile
├── README.md
├── index.js
├── package.json
├── package-lock.json
│
└── views/
    └── ...
```

## CI/CD Pipeline Stages

The Jenkins pipeline contains the following stages:

### 1. Checkout

Jenkins fetches the latest source code from the GitHub repository.

### 2. Install Dependencies

Installs application dependencies using:

```bash
npm ci
```

### 3. Code Validation

Checks JavaScript syntax:

```bash
node --check index.js
```

### 4. Build Docker Image

Builds the Docker image and tags it using the Jenkins build number.

```bash
docker build -t omshankar2002/simple-nodejs-app:<BUILD_NUMBER> .
```

### 5. Push to Docker Hub

Authenticates with Docker Hub using Jenkins credentials and pushes both versioned and latest tags.

```text
omshankar2002/simple-nodejs-app:<BUILD_NUMBER>
omshankar2002/simple-nodejs-app:latest
```

## Docker Configuration

The application is containerized using the following Dockerfile:

```dockerfile
FROM node:24-alpine

WORKDIR /app

COPY package*.json ./

RUN npm ci --omit=dev

COPY . .

EXPOSE 3000

CMD ["npm", "start"]
```

### .dockerignore

```text
node_modules
npm-debug.log
.git
.gitignore
.env
.env.*
!.env.example
README.md
```

## Run the Application Locally

### 1. Clone the repository

```bash
git clone https://github.com/omshankar2002/devops-project-01.git

cd devops-project-01
```

### 2. Install dependencies

```bash
npm ci
```

### 3. Start the application

```bash
npm start
```

The application runs on:

```text
http://localhost:3000
```

## Run Using Docker

### 1. Build Docker image

```bash
docker build -t simple-nodejs-app:v1 .
```

### 2. Run Docker container

```bash
docker run -d \
  --name devops-node-app \
  -p 3000:3000 \
  simple-nodejs-app:v1
```

### 3. Verify running container

```bash
docker ps
```

### 4. View container logs

```bash
docker logs devops-node-app
```

### 5. Stop and remove container

```bash
docker rm -f devops-node-app
```

## Jenkins Configuration

Jenkins was installed on an AWS EC2 Ubuntu instance.

### Required Jenkins Plugins

- Git
- GitHub
- Pipeline
- Docker Pipeline
- Credentials Binding
- NodeJS

### Jenkins Credentials

Docker Hub authentication is configured using Jenkins Credentials.

| Setting | Value |
|---|---|
| Credential Type | Username with password |
| Username | Docker Hub username |
| Password | Docker Hub Access Token |
| Credential ID | `dockerhub-credentials` |

The Docker Hub access token is stored securely in Jenkins Credentials and is not hardcoded in the Jenkinsfile.

### Create Pipeline Job

1. Open the Jenkins dashboard.
2. Select **New Item**.
3. Enter the pipeline job name.
4. Select **Pipeline**.
5. Choose **Pipeline script from SCM**.
6. Select Git as SCM.
7. Add the GitHub repository URL.
8. Set branch to `*/master`.
9. Set script path to `Jenkinsfile`.
10. Save and run the pipeline.

## GitHub Webhook Configuration

GitHub Webhooks are configured to trigger Jenkins automatically whenever a developer pushes new code.

### Webhook Settings

| Setting | Value |
|---|---|
| Payload URL | `http://<EC2-PUBLIC-IP>:8080/github-webhook/` |
| Content Type | `application/json` |
| Trigger Event | Just the push event |
| Active | Enabled |

### Jenkins Build Trigger

Enable:

**GitHub hook trigger for GITScm polling**

After configuration, every new push to the configured GitHub branch triggers the Jenkins pipeline automatically.

## AWS Infrastructure

| Component | Configuration |
|---|---|
| Cloud Provider | AWS |
| Compute Service | Amazon EC2 |
| Operating System | Ubuntu |
| CPU | 2 vCPU |
| RAM | Approximately 4 GB |
| Storage | 28 GB root volume |
| Jenkins Port | 8080 |
| Application Port | 3000 |

*Note: Resource values describe the development environment used for this project.*

## Docker Hub Repository

Docker images are published to:

[Docker Hub - simple-nodejs-app](https://hub.docker.com/r/omshankar2002/simple-nodejs-app)

## GitHub Repository

[View Source Code](https://github.com/omshankar2002/devops-project-01)

## Learning Outcomes

Through this project, I gained practical experience with:

- Setting up and managing an AWS EC2 Ubuntu server.
- Installing and configuring Jenkins.
- Understanding CI/CD pipeline concepts.
- Integrating GitHub with Jenkins.
- Configuring GitHub Webhooks.
- Writing a declarative Jenkinsfile.
- Containerizing Node.js applications using Docker.
- Building and tagging Docker images.
- Pushing Docker images to Docker Hub.
- Managing Jenkins credentials securely.
- Troubleshooting CI/CD pipeline execution.

## Future Enhancements

The following improvements are planned for future projects:

- Kubernetes deployment using Minikube.
- Kubernetes Deployments, Services, and Ingress.
- Automated deployment after successful Docker image publishing.
- Monitoring using Prometheus and Grafana.
- Infrastructure provisioning using Terraform.
- Configuration management using Ansible.

## Author

**Om Shankar**

Aspiring DevOps Engineer

GitHub: [@omshankar2002](https://github.com/omshankar2002)

---

⭐ If you find this project useful, feel free to explore the repository and share your feedback.

GitHub webhook test

This is only for learning purpose.
