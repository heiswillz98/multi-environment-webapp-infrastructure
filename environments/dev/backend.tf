
terraform {
  cloud {
  
    organization = "Terraform_willz"
    

    workspaces {
      name = "multi-env-webapp-dev"
    }
  }
}

terraform {
  required_version = ">= 1.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}
