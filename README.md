# Hello-App Deployment on AWS EKS

## Application URL

http://a45fe945a5674495dacb22622eb03384-1100555047.us-west-2.elb.amazonaws.com/

## Overview
This repository demonstrates a full **Infrastructure as Code (IaC)** and **CI/CD** workflow using:

- **Terraform**: To provision AWS EKS cluster and networking resources.  
- **Docker**: To containerize the application.  
- **Kubernetes**: To deploy the application using manifests.  
- **GitHub Actions**: For CI/CD pipeline to automate build, push, scanning, and deployment.  
- **Trivy**: To scan Docker images for vulnerabilities.  

The application is deployed as a **LoadBalancer service** on AWS EKS and is publicly accessible.

---

## Architecture

GitHub Actions → Build Docker Image → Push to ECR → Scan with Trivy → Deploy to EKS → LoadBalancer → Public URL


**Components:**

- **EKS Cluster**: Provisioned with Terraform.  
- **Docker Image**: Built from `Dockerfile`.  
- **Kubernetes Deployment & Service**: Deployment (`Deployment`) and Service (`LoadBalancer`) manifests.  
- **CI/CD**: GitHub Actions workflow `.github/workflows/ci-cd.yml`.  
- **Vulnerability Scanning**: Trivy scans the Docker image before deployment.

---

## Pre-requisites

1. AWS Account with:
   - IAM user with permissions for EKS, ECR, and related resources.  
   - Terraform installed locally.  
   - AWS CLI configured.  
2. GitHub repository with secrets configured:
   - `AWS_ACCESS_KEY_ID`  
   - `AWS_SECRET_ACCESS_KEY`  
   - `AWS_REGION`  
   - `ECR_REGISTRY`  
   - `ECR_REPOSITORY`  
   - `EKS_CLUSTER_NAME`  

3. Docker installed locally for local builds if needed.

---


---

## Setup & Deployment

### 1. Provision Infrastructure

cd terraform
terraform init
terraform plan
terraform apply


This will create:

EKS cluster

Node group

Required networking (VPC, subnets, security groups)

2. Push Code to GitHub
git add .
git commit -m "Initial commit"
git push origin main

GitHub Actions will automatically trigger the CI/CD workflow.

3. CI/CD Pipeline Steps

Checkout code

Configure AWS credentials

Login to AWS ECR

Build Docker image and push to ECR

Scan Docker image with Trivy

Install kubectl

Update kubeconfig for EKS

Render manifests and deploy to EKS

Wait for rollout and display pod & service info

Verification

After the pipeline runs successfully:

Pods
kubectl get pods -l app=hello -o wide

Service & LoadBalancer
kubectl get svc hello-service -o wide
