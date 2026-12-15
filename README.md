# DevOps Infrastructure Automation & CI/CD Pipeline

A hands-on DevOps project demonstrating infrastructure provisioning, configuration management, containerization, and automated website deployment using AWS and GitHub Actions.

## Project Overview

This project automates the deployment of a portfolio website using modern DevOps tools and AWS services.

Infrastructure is managed using Terraform, configuration management is handled by Ansible, and GitHub Actions automates validation and deployment.

The website is stored in a private Amazon S3 bucket and delivered globally through Amazon CloudFront.

## Architecture

```text
Developer
    |
    v
GitHub Repository
    |
    v
GitHub Actions
    |
    +----------------------+
    |                      |
    v                      v
Validation Job        Deployment Job
    |                      |
    v                      v
Ansible Syntax        GitHub OIDC
Docker Compose        AWS IAM Role
Terraform Validate         |
                           v
                      Amazon S3
                    (Private Bucket)
                           |
                           v
                       CloudFront
                           |
                           v
                    Portfolio Website
```

## Technologies Used

| Technology | Purpose |
|---|---|
| Linux (Ubuntu WSL) | Development environment |
| Git & GitHub | Version control |
| Docker | Containerization |
| Docker Compose | Container configuration |
| Nginx | Web server |
| Ansible | Configuration management |
| Terraform | Infrastructure as Code |
| AWS S3 | Private website storage |
| AWS CloudFront | Content delivery and HTTPS |
| AWS IAM | Access and permissions management |
| GitHub OIDC | Secure AWS authentication |
| GitHub Actions | CI/CD automation |

## AWS Infrastructure

Terraform manages the following AWS resources:

- Amazon S3 bucket for website files.
- S3 public access block to prevent public bucket access.
- S3 versioning for object recovery.
- S3 server-side encryption using AES256.
- S3 lifecycle management to expire old object versions.
- CloudFront distribution for website delivery.
- CloudFront Origin Access Control (OAC) for secure access to the private S3 bucket.
- IAM OIDC identity provider for GitHub Actions.
- IAM deployment role and least-privilege policies.
- IAM permissions for CloudFront cache invalidation.

**Security approach:** The S3 bucket remains private. CloudFront uses Origin Access Control to retrieve website content securely.

## CI/CD Pipeline

The GitHub Actions workflow is located at:

`.github/workflows/ci.yml`

### Continuous Integration (CI)

The validation job performs:

1. Repository checkout.
2. Python environment setup.
3. Ansible installation.
4. Ansible playbook syntax validation.
5. Docker Compose configuration validation.
6. Terraform formatting check.
7. Terraform initialization.
8. Terraform configuration validation.

### Continuous Deployment (CD)

The deployment job:

1. Runs after successful validation.
2. Checks out the repository.
3. Authenticates with AWS using GitHub OIDC.
4. Assumes the configured IAM deployment role.
5. Synchronizes website files to the S3 bucket.
6. Verifies the S3 deployment.
7. Invalidates the CloudFront cache.

No permanent AWS access keys are stored in GitHub Actions.

## Project Structure

```text
devops-terraform-ansible/
│
├── .github/
│   └── workflows/
│       └── ci.yml
│
├── ansible/
│   ├── inventory/
│   ├── environments/
│   ├── playbooks/
│   └── roles/
│
├── terraform/
│   ├── main.tf
│   ├── variables.tf
│   ├── s3.tf
│   ├── outputs.tf
│   ├── iam_github.tf
│   ├── cloudfront.tf
│   └── iam_cloudfront.tf
│
├── website/
│   └── index.html
│
├── Dockerfile
├── docker-compose.yml
├── ansible.cfg
└── README.md
```

## Deployment Workflow

1. Make changes to the website locally.
2. Commit and push changes to the `main` branch.
3. GitHub Actions automatically starts the pipeline.
4. CI validates the project configuration.
5. CD authenticates with AWS using OIDC.
6. Website files are synchronized to S3.
7. CloudFront cache is invalidated.
8. Updated website content becomes available through the CloudFront URL.

## Website

**Live project:**

https://d3e7p3b6ozkcep.cloudfront.net

## Security Practices

- Private S3 bucket.
- S3 Block Public Access enabled.
- Server-side encryption enabled.
- IAM least-privilege permissions.
- GitHub OIDC authentication.
- No permanent AWS access keys in GitHub Actions.
- CloudFront Origin Access Control.
- Terraform-managed infrastructure.

## Learning Objectives

Through this project, I practised:

- Infrastructure as Code with Terraform.
- Configuration management with Ansible.
- Containerization with Docker.
- CI/CD pipeline implementation.
- AWS IAM roles and policies.
- GitHub OIDC authentication.
- Private S3 bucket configuration.
- CloudFront CDN integration.
- Automated website deployment.
- Basic AWS security and cost management.

## Future Improvements

- Improve monitoring and logging.
- Add deployment notifications.
- Improve website design.
- Add automated security checks.
- Improve pipeline troubleshooting and documentation.

---

**Project:** DevOps Infrastructure Automation & CI/CD  
**Repository:** [devops-terraform-ansible](https://github.com/masud427/devops-terraform-ansible)
