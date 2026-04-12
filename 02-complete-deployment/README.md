# End-to-End Automated Web Infrastructure (CI/CD)

A professional DevOps project demonstrating a fully automated GitOps pipeline. This project transitions a manual Linux administration workflow into a modern, containerized, and automated cloud environment.

##  Project Architecture & Flow
The project follows a "Push-to-Deploy" model. Every change made to the source code triggers a series of automated events that result in a zero-touch deployment to AWS.



### The Workflow:
1.  **Infrastructure as Code (IaC):** AWS environment (VPC, EC2, SG) is provisioned using **Terraform**.
2.  **Configuration Management:** **Ansible** bootstraps the server, installing Docker and setting up permissions.
3.  **Continuous Integration:** **Jenkins** listens for GitHub Webhooks.
4.  **Containerization:** Upon a `git push`, Jenkins builds a **Docker** image tagged with the unique Build ID.
5.  **Artifact Management:** The image is pushed to **Docker Hub**.
6.  **Continuous Deployment:** Jenkins uses SSH/Ansible to pull the latest image and restart the container on the production EC2 instance.

##  Tech Stack
* **Cloud Provider:** AWS (VPC, Subnets, EC2, Security Groups)
* **Infrastructure:** Terraform
* **Configuration:** Ansible
* **Containerization:** Docker
* **CI/CD Orchestration:** Jenkins
* **Version Control:** GitHub (Private Repository)

##  Milestones & Verification

### 1. Infrastructure Success
Terraform successfully created the AWS environment and Ansible configured the remote node.
![Infrastructure Success](./images/aws-infra-ansible-setup.png)

### 2. CI/CD Pipeline
The Jenkins pipeline successfully automated the build and push stages.
![CI/CD Pipeline](./images/jenkins-pipeline-build-success.png)

### 3. The Live Result
The website is live and was updated automatically via a GitHub Webhook.
![Live Result](./images/final-automated-deployment.png)

## 🚦 How to Reproduce
1.  **Provision:** Run `terraform apply` in the `/terraform` directory.
2.  **Configure:** Run `ansible-playbook -i inventory.ini configuration.yaml`.
3.  **Automate:** Configure Jenkins with the provided `Jenkinsfile` and link the GitHub Webhook.
4.  **Deploy:** Simply `git push` changes to the `main` branch.