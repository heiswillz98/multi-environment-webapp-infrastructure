
terraform {
  cloud {
  
    organization = "Terraform_willz"
    

    workspaces {
      name = "multi-env-webapp-dev"
    }
  }
}


