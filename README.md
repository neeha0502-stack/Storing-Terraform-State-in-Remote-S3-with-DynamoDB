# Terraform Remote State with AWS S3 and DynamoDB

## Overview
This lab demonstrates how to configure Terraform to use a **remote backend** with **AWS S3** for state storage and **DynamoDB** for state locking.

A simple EC2 instance is provisioned to validate:
- Remote state storage in S3
- State locking using DynamoDB
- Standard Terraform workflow execution

---

## Prerequisites
You must have the following installed and configured:

- AWS Account
- Terraform
- AWS CLI
- IAM user with permissions for:
  - S3
  - DynamoDB
  - EC2
- Git

---

## Project Structure
├── main.tf
├── providers.tf
├── variables.tf
├── README.md
└── .gitignore


---

## Remote Backend Configuration
Terraform is configured to store its state remotely in S3 and use DynamoDB for locking.

> **Important:**  
> The S3 bucket and DynamoDB table must exist **before** running `terraform init`.

```hcl
terraform {
  backend "s3" {
    bucket         = "my-terraform-state-bucket"
    key            = "terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
    dynamodb_table = "terraform-state-lock"
  }
}

Required AWS Resources
S3 Bucket

Versioning enabled (recommended)

Same region as backend configuration

DynamoDB Table

Table name: terraform-state-lock

Partition key: LockID (String)

### Terraform Workflow

Initialize Terraform:
terraform init

Validate configuration:
terraform validate

Preview changes:
terraform plan

Apply infrastructure:
terraform apply -auto-approve

Destroy resources:
terraform destroy -auto-approve