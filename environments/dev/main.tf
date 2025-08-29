

terraform {
  required_version = ">= 1.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Call the networking module
module "networking" {
  source = "../../modules/networking"
  
  # Environment-specific variables
  environment = var.environment
  
  # VPC and subnet configuration
  vpc_cidr             = var.vpc_cidr
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
  
  # Availability Zones
  availability_zones = var.availability_zones
  
  # Tags
  tags = var.tags
}

# Call the compute module
module "compute" {
  source = "../../modules/compute"
  
  # Environment-specific variables
  environment = var.environment
  
  # Networking outputs
  vpc_id          = module.networking.vpc_id
  public_subnets  = module.networking.public_subnets
  private_subnets = module.networking.private_subnets
  
  # Security groups
  alb_security_group_id = module.networking.alb_security_group_id
  ec2_security_group_id = module.networking.ec2_security_group_id
  
  # Instance configuration
  instance_type = var.instance_type
  min_size      = var.min_size
  max_size      = var.max_size
  desired_size  = var.desired_size
  
  # Tags
  tags = var.tags
}

# Call the database module
module "database" {
  source = "../../modules/database"
  
  # Environment-specific variables
  environment = var.environment
  
  # Networking outputs
  private_subnets = module.networking.private_subnets
  
  # Security groups
  db_security_group_id = module.networking.db_security_group_id
  
  # Database configuration
  db_instance_class = var.db_instance_class
  db_name          = var.db_name
  db_username      = var.db_username
  db_password      = var.db_password
  
  # Tags
  tags = var.tags
}
