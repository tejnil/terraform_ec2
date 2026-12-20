# Terraform AWS EC2 Instance

## Project Overview
This project uses Terraform to create an EC2 instance on AWS.

Terraform is an Infrastructure as Code (IaC) tool that helps to provision and manage AWS resources.

## Project Files

### 1. provider.tf
This file defines the AWS provider configuration.

- Provider: AWS
- Region: ap-south-1 (Mumbai)
- Profile: config

### 2. resource.tf
This file contains the AWS resources configuration.

**Data Source:**
- Fetches an existing Security Group.
- Security Group Name: my-sg

**EC2 Instance:**
- AMI ID: ami-0685bcc683dadb6b9
- Instance Type: t3.micro
- Key Pair: ubuntu
- Security Group: my-sg
- Instance Name: webserver

## Prerequisites

- AWS Account
- Terraform installed
- AWS CLI installed
- AWS CLI profile configured with the name `config`
- Existing AWS Security Group named `my-sg`
- Existing EC2 Key Pair named `ubuntu`

## Terraform Commands

**1. Initialize Terraform**

```bash
terraform init
```

**2. Validate Configuration**

```bash
terraform validate
```

**3. Check Execution Plan**

```bash
terraform plan
```

**4. Create EC2 Instance**

```bash
terraform apply
```

Type `yes` to confirm.

**5. Destroy Infrastructure**

```bash
terraform destroy
```

Type `yes` to confirm.

## Expected Output

After successful execution, Terraform creates an EC2 instance with the following configuration:

- Region: Mumbai
- Instance Type: t3.micro
- Instance Name: webserver
- Security Group: my-sg

## Conclusion

This project demonstrates how to use Terraform to provision an AWS EC2 instance using an existing Security Group and AWS provider configuration.