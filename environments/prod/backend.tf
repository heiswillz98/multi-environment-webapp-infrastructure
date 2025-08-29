

terraform {
  cloud {
    # HCP Terraform Cloud workspace configuration
    
    # Your HCP organization name
    organization = "Terraform_willz"
    
    # Workspace name for production environment
    workspaces {
      name = "multi-env-webapp-prod"
    }
  }
}
