# Centralizar o arquivo de controle de estado do terraform
terraform {
  required_version = "~> 1.15.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
  backend "s3" {
    # O backend será sobrescrito com o comando terraform init -backend-config
    # bucket = "terraform-state"
    # key    = "infra/terraform.tfstate"
    # region = "us-east-1"
    use_lockfile = true # <-- DynamoDB table for state locking    
    #encrypt      = true # <-- Enable server-side encryption for the state file  
  }
}