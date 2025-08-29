

# Environment Configuration
variable "environment" {
  description = "Environment name (e.g., dev, prod)"
  type        = string
}

# Networking Variables
variable "vpc_id" {
  description = "ID of the VPC"
  type        = string
}

variable "public_subnets" {
  description = "IDs of the public subnets"
  type        = list(string)
}

variable "private_subnets" {
  description = "IDs of the private subnets"
  type        = list(string)
}

variable "alb_security_group_id" {
  description = "ID of the ALB security group"
  type        = string
}

variable "ec2_security_group_id" {
  description = "ID of the EC2 security group"
  type        = string
}

# Instance Configuration
variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "min_size" {
  description = "Minimum size of Auto Scaling Group"
  type        = number
}

variable "max_size" {
  description = "Maximum size of Auto Scaling Group"
  type        = number
}

variable "desired_size" {
  description = "Desired size of Auto Scaling Group"
  type        = number
}

# Tags
variable "tags" {
  description = "Common tags for all resources"
  type        = map(string)
}
