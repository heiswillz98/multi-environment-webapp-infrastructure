# 🚀 Setup Guide - Multi-Environment Web Application Infrastructure

This guide will walk you through setting up your multi-environment Terraform infrastructure with HCP backend.

## 📋 Prerequisites

Before you begin, ensure you have the following:

### 1. **Terraform Installation**
```bash
# Check if Terraform is installed
terraform --version

# If not installed, follow: https://developer.hashicorp.com/terraform/downloads
```

### 2. **AWS CLI Configuration**
```bash
# Install AWS CLI
# macOS: brew install awscli
# Ubuntu: sudo apt install awscli

# Configure AWS credentials
aws configure

# Or set environment variables
export AWS_ACCESS_KEY_ID="your_access_key"
export AWS_SECRET_ACCESS_KEY="your_secret_key"
export AWS_DEFAULT_REGION="us-east-1"
```

### 3. **HashiCorp Cloud Platform (HCP) Account**
- Sign up at [https://portal.cloud.hashicorp.com/](https://portal.cloud.hashicorp.com/)
- Create an organization
- Create workspaces for each environment

## 🏗️ HCP Workspace Setup

### 1. **Create Organization**
- Go to HCP Portal
- Create a new organization (e.g., `your-company`)

### 2. **Create Workspaces**
Create two workspaces:
- **Development**: `multi-env-webapp-dev`
- **Production**: `multi-env-webapp-prod`

### 3. **Configure AWS Credentials in HCP**
For each workspace:
1. Go to **Settings** → **Variables**
2. Add AWS credentials:
   - `AWS_ACCESS_KEY_ID` (sensitive)
   - `AWS_SECRET_ACCESS_KEY` (sensitive)
   - `AWS_DEFAULT_REGION` (not sensitive)

## 🔧 Configuration Updates

### 1. **Update Backend Configuration**
Edit the `backend.tf` files in each environment:

**Development** (`environments/dev/backend.tf`):
```hcl
terraform {
  cloud {
    organization = "your-organization-name"  # Replace with your org name
    workspaces {
      name = "multi-env-webapp-dev"         # Replace with your workspace name
    }
  }
}
```

**Production** (`environments/prod/backend.tf`):
```hcl
terraform {
  cloud {
    organization = "your-organization-name"  # Replace with your org name
    workspaces {
      name = "multi-env-webapp-prod"        # Replace with your workspace name
    }
  }
}
```

### 2. **Set Database Password**
The database password is marked as sensitive and should be provided via:
- Command line: `terraform apply -var="db_password=your_secure_password"`
- Environment variable: `export TF_VAR_db_password="your_secure_password"`
- HCP workspace variable (recommended for production)

## 🚀 Deployment Steps

### **Phase 1: Development Environment (Recommended First)**

1. **Navigate to dev environment**:
```bash
cd environments/dev
```

2. **Initialize Terraform**:
```bash
terraform init
```

3. **Plan the deployment**:
```bash
terraform plan
```

4. **Apply the configuration**:
```bash
terraform apply -var="db_password=your_secure_password"
```

### **Phase 2: Production Environment**

1. **Navigate to prod environment**:
```bash
cd environments/prod
```

2. **Initialize Terraform**:
```bash
terraform init
```

3. **Plan the deployment**:
```bash
terraform plan
```

4. **Apply the configuration**:
```bash
terraform apply -var="db_password=your_secure_password"
```

## 🔍 Verification Steps

### 1. **Check VPC Creation**
```bash
aws ec2 describe-vpcs --filters "Name=tag:Environment,Values=dev"
```

### 2. **Verify Subnets**
```bash
aws ec2 describe-subnets --filters "Name=vpc-id,Values=vpc-xxxxx"
```

### 3. **Check Load Balancer**
```bash
aws elbv2 describe-load-balancers
```

### 4. **Verify Auto Scaling Group**
```bash
aws autoscaling describe-auto-scaling-groups
```

### 5. **Check RDS Instance**
```bash
aws rds describe-db-instances
```

## 🛠️ Troubleshooting

### Common Issues:

1. **HCP Authentication Error**:
   - Ensure you're logged into HCP CLI: `terraform login`
   - Check workspace permissions

2. **AWS Credentials Error**:
   - Verify AWS credentials in HCP workspace variables
   - Check AWS CLI configuration locally

3. **Module Not Found**:
   - Ensure you're in the correct environment directory
   - Check module source paths

4. **Permission Denied**:
   - Verify AWS IAM permissions
   - Check security group configurations

## 📊 Monitoring Setup

### 1. **CloudWatch Alarms**
- CPU utilization monitoring
- Auto-scaling notifications
- Database performance metrics

### 2. **Logging**
- VPC Flow Logs
- ALB Access Logs
- RDS Slow Query Logs

## 🔒 Security Considerations

1. **Database Access**:
   - RDS instances are in private subnets
   - Access only through security groups
   - Use strong passwords

2. **Network Security**:
   - Public subnets only for ALB
   - Private subnets for compute and database
   - Minimal security group rules

3. **State Management**:
   - Remote state in HCP
   - State encryption enabled
   - Access control through HCP

## 📚 Next Steps

After successful deployment:

1. **Test Auto-scaling**: Generate load to test scaling policies
2. **Monitor Performance**: Set up CloudWatch dashboards
3. **Backup Strategy**: Configure automated backups
4. **Documentation**: Update runbooks and procedures

## 🆘 Getting Help

- **Terraform Documentation**: [https://developer.hashicorp.com/terraform/docs](https://developer.hashicorp.com/terraform/docs)
- **AWS Documentation**: [https://docs.aws.amazon.com/](https://docs.aws.amazon.com/)
- **HCP Documentation**: [https://developer.hashicorp.com/hcp/docs](https://developer.hashicorp.com/hcp/docs)

---

**Happy Terraforming! 🚀**

Remember: Always test in development first, and never deploy untested changes to production!
