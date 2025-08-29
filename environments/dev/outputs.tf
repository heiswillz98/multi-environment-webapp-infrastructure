
# VPC and Networking Outputs
output "vpc_id" {
  description = "ID of the VPC"
  value       = module.networking.vpc_id
}

output "vpc_cidr_block" {
  description = "CIDR block of the VPC"
  value       = module.networking.vpc_cidr_block
}

output "public_subnets" {
  description = "IDs of the public subnets"
  value       = module.networking.public_subnets
}

output "private_subnets" {
  description = "IDs of the private subnets"
  value       = module.networking.private_subnets
}

# Load Balancer Outputs
output "alb_dns_name" {
  description = "DNS name of the Application Load Balancer"
  value       = module.compute.alb_dns_name
}

output "alb_zone_id" {
  description = "Zone ID of the Application Load Balancer"
  value       = module.compute.alb_zone_id
}

output "alb_arn" {
  description = "ARN of the Application Load Balancer"
  value       = module.compute.alb_arn
}

# Auto Scaling Group Outputs
output "asg_name" {
  description = "Name of the Auto Scaling Group"
  value       = module.compute.asg_name
}

output "asg_arn" {
  description = "ARN of the Auto Scaling Group"
  value       = module.compute.asg_arn
}

output "asg_desired_capacity" {
  description = "Desired capacity of the Auto Scaling Group"
  value       = module.compute.asg_desired_capacity
}

# Database Outputs
output "db_endpoint" {
  description = "RDS instance endpoint"
  value       = module.database.db_endpoint
}

output "db_port" {
  description = "RDS instance port"
  value       = module.database.db_port
}

output "db_name" {
  description = "Database name"
  value       = module.database.db_name
}

output "db_username" {
  description = "Database master username"
  value       = module.database.db_username
}

# Security Group Outputs
output "alb_security_group_id" {
  description = "ID of the ALB security group"
  value       = module.networking.alb_security_group_id
}

output "ec2_security_group_id" {
  description = "ID of the EC2 security group"
  value       = module.networking.ec2_security_group_id
}

output "db_security_group_id" {
  description = "ID of the database security group"
  value       = module.networking.db_security_group_id
}

# Environment Information
output "environment" {
  description = "Environment name"
  value       = var.environment
}

output "deployment_region" {
  description = "AWS region where resources are deployed"
  value       = "us-east-1"
}

# Application Access Information
output "application_url" {
  description = "URL to access the web application"
  value       = "http://${module.compute.alb_dns_name}"
}


