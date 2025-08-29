# Multi-Environment Web Application Infrastructure with Auto-Scaling

This project demonstrates a production-ready web application infrastructure using Terraform with HashiCorp Cloud Platform (HCP) backend, featuring automatic scaling capabilities across multiple environments.

## 🏗️ Architecture Overview

```
Internet → Application Load Balancer → Auto Scaling Group → RDS MySQL Database
                    ↓
              HCP Backend (Remote State)
```

## 📁 Project Structure

```
terraform-web-platform/
├── environments/          # Environment-specific configurations
│   ├── dev/             # Development environment
│   └── prod/            # Production environment
├── modules/              # Reusable Terraform modules
│   ├── networking/       # VPC, subnets, security groups
│   ├── compute/          # ALB, Auto Scaling Group, EC2
│   └── database/         # RDS MySQL instance
├── README.md             # This file
└── .gitignore           # Git ignore patterns
```

## 🚀 Core Components

### 1. Network Foundation (`modules/networking`)
- VPC with public and private subnets (across 2 Availability Zones)
- Internet Gateway for public access
- NAT Gateway for private subnet internet access
- Route Tables for traffic routing
- Security Groups for web and database tiers

### 2. Compute Layer (`modules/compute`)
- Application Load Balancer (ALB) in public subnets
- Auto Scaling Group with EC2 instances in private subnets
- Launch Template with user data for app setup
- Target Groups for health checks
- Auto Scaling Policies based on CPU utilization

### 3. Database Layer (`modules/database`)
- RDS MySQL instance in private subnets
- DB Subnet Group (multi-AZ deployment)
- Parameter Groups for database optimization
- Automated backups and maintenance windows

## 🛠️ Prerequisites

- Terraform >= 1.0
- AWS CLI configured
- HashiCorp Cloud Platform (HCP) account
- AWS credentials with appropriate permissions

## 📋 Implementation Phases

1. **Phase 1**: Foundation & Planning ✅
2. **Phase 2**: Networking Module
3. **Phase 3**: Compute Module
4. **Phase 4**: Database Module
5. **Phase 5**: Environment Configuration
6. **Phase 6**: Monitoring & Testing
7. **Phase 7**: Documentation & Cleanup

## 🚀 Quick Start

### For Development Environment:
```bash
cd environments/dev
terraform init
terraform plan
terraform apply
```

### For Production Environment:
```bash
cd environments/prod
terraform init
terraform plan
terraform apply
```

## 🔧 Configuration

Each environment has its own configuration files:
- `main.tf` - Main resource definitions
- `variables.tf` - Variable declarations
- `terraform.tfvars` - Environment-specific values
- `provider.tf` - AWS provider configuration
- `backend.tf` - HCP remote state configuration
- `outputs.tf` - Output values

## 📊 Monitoring

- CloudWatch metrics and alarms
- Auto-scaling based on CPU utilization
- Database performance monitoring

## 🔒 Security Features

- Private subnets for compute and database resources
- Security groups with minimal required access
- RDS encryption at rest
- VPC isolation
- SSH access only from ALB security group

## 💰 Cost Optimization

- Development environment uses t3.micro instances
- Production environment uses t3.small instances
- Auto-scaling prevents over-provisioning
- RDS instance sizing based on environment needs

## 🧪 Testing & Validation

- Health checks on ALB
- Auto-scaling policies tested
- Database connectivity verified
- Security group rules validated

## 🔒 Security Features

- Private subnets for compute and database resources
- Security groups with minimal required access
- RDS encryption at rest
- VPC isolation

## 🤝 Contributing

1. Follow the modular structure
2. Test changes in dev environment first
3. Use consistent naming conventions
4. Document all variables and outputs

## 📚 Resources

- [Terraform AWS Provider Documentation](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [Terraform Modules Documentation](https://developer.hashicorp.com/terraform/language/modules)
- [AWS Well-Architected Framework](https://aws.amazon.com/architecture/well-architected/)

## 📄 License

This project is for educational purposes. Please ensure compliance with AWS usage policies and your organization's security requirements.

---

**Happy Terraforming! 🚀**
