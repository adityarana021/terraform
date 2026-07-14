# 🚀 Terraform AWS Infrastructure

Infrastructure as Code (IaC) project to provision a production-style AWS environment for the **VProfile** application using **Terraform**.

## 🛠️ Services Used

- Amazon VPC
- Public & Private Subnets
- Internet Gateway
- NAT Gateway
- Route Tables
- Security Groups
- EC2 Bastion Host
- Elastic Beanstalk
- Amazon RDS (MySQL)
- Amazon ElastiCache (Memcached)
- Amazon MQ (RabbitMQ)

## 🚀 Getting Started

```bash
terraform init
terraform validate
terraform plan
terraform apply
```

Destroy resources:

```bash
terraform destroy
```

## 📁 Project Structure

```
providers.tf
vars.tf
vpc.tf
secgrp.tf
backend-services.tf
bean-app.tf
bean-env.tf
bastion-host.tf
keypairs.tf
output.tf
```

## 📌 Skills Demonstrated

- Terraform
- AWS Infrastructure
- Infrastructure as Code (IaC)
- AWS Networking
- Security Groups
- Elastic Beanstalk
- RDS
- DevOps

---
⭐ Feel free to fork this repository and explore the infrastructure.
