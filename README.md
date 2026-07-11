# Terraform AWS EC2 Web Server Deployment 🚀

## Project Overview

This project demonstrates the deployment of a fully automated web server infrastructure on AWS using Terraform Infrastructure as Code (IaC).

The objective of this project is to provision an AWS EC2 instance, configure network security, and automatically install and configure an Apache web server using Terraform.

The complete infrastructure lifecycle is managed using Terraform, including resource creation, configuration, and outputs. The project is version-controlled using Git and hosted on GitHub.

---

# Architecture

```
Developer
    |
    |
Terraform CLI
    |
    |
AWS Provider
    |
    |
AWS Cloud
    |
    |
+--------------------------------+
|        EC2 Instance            |
|                                |
|  Amazon Linux                  |
|  t3.micro Instance             |
|  Apache Web Server             |
|                                |
+--------------------------------+
          |
          |
          |
   Public Website Access
```

---

# Technologies Used

* Terraform
* AWS EC2
* AWS Security Groups
* Amazon Linux
* Apache HTTP Server
* AWS CLI
* Git
* GitHub

---

# AWS Resources Created

## EC2 Instance

Terraform provisions an EC2 instance with:

* Amazon Linux AMI
* t3.micro instance type
* Public IP address
* SSH key pair authentication
* Automated Apache installation using user data

---

## Security Group

A Security Group is created to control inbound and outbound traffic.

### Inbound Rules

| Protocol | Port | Description                  |
| -------- | ---- | ---------------------------- |
| TCP      | 22   | SSH access from developer IP |
| TCP      | 80   | HTTP access from internet    |

### Outbound Rules

| Protocol | Port | Description                  |
| -------- | ---- | ---------------------------- |
| All      | All  | Allow outbound communication |

---

# Terraform Project Structure

```
terraform-aws-ec2-webserver/

├── main.tf
├── provider.tf
├── variables.tf
├── outputs.tf
├── userdata.sh
├── terraform.tfvars.example
├── .gitignore
└── README.md
```

---

# Terraform Workflow

## 1. Initialize Terraform

```bash
terraform init
```

Downloads required providers and initializes the Terraform working directory.

---

## 2. Format Terraform Code

```bash
terraform fmt
```

Formats Terraform configuration files according to standard Terraform style.

---

## 3. Validate Configuration

```bash
terraform validate
```

Checks whether the Terraform configuration is syntactically correct.

---

## 4. Preview Infrastructure Changes

```bash
terraform plan
```

Creates an execution plan showing what resources Terraform will create or modify.

---

## 5. Deploy Infrastructure

```bash
terraform apply
```

Creates AWS resources defined in the Terraform configuration.

Resources created:

* EC2 Instance
* Security Group

---

## 6. Destroy Infrastructure

```bash
terraform destroy
```

Removes all AWS resources created by Terraform.

---

# Automation Using User Data

The EC2 instance is automatically configured during startup using a user data script.

The script performs:

* System update
* Apache HTTP server installation
* Apache service startup
* Apache service enablement
* Website file creation

This removes the need for manual server configuration.

---

# Terraform Outputs

After successful deployment, Terraform provides:

* EC2 Instance ID
* Public IP Address
* Website URL

Example:

```
instance_id = "i-xxxxxxxxxxxxxxxxx"

instance_public_ip = "xx.xx.xx.xx"

website_url = "http://xx.xx.xx.xx"
```

---

# Security Practices Implemented

✅ AWS credentials are not stored in the repository

✅ Terraform state files are excluded using `.gitignore`

✅ Sensitive variable files are not uploaded

✅ SSH access is restricted to the developer IP address

✅ Infrastructure changes are reviewed using `terraform plan` before deployment

---

# Deployment Result

After deployment, the EC2 instance hosts a live Apache web server accessible through the public IP address.

Example:

```
http://<EC2-PUBLIC-IP>
```

---

# Key Learnings

Through this project, the following DevOps concepts were implemented:

* Infrastructure as Code using Terraform
* AWS resource provisioning
* Terraform variables and outputs
* Security Group configuration
* EC2 automation using user data
* Terraform state management
* Git version control workflow
* Cloud deployment practices

---

# Future Improvements

Possible enhancements:

* Add Terraform remote state using AWS S3 and DynamoDB
* Add Terraform modules for reusable infrastructure
* Add CI/CD pipeline using GitHub Actions
* Add monitoring using AWS CloudWatch
* Add HTTPS support using Application Load Balancer

---

# Author

Swajith
