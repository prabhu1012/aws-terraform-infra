terraform {
  required_version = ">= 1.10"

  backend "s3" { # state S3 mein rakho
    bucket       = "aws-terraform-infra-tfstate-6f4d4f22bc9c4c7ceaa51dbf02"
    key          = "dev/terraform.tfstate" # bucket ke andar path
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true # ek waqt par ek hi apply
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "ap-south-1"

  default_tags {
    tags = {
      Project     = "aws-terraform-infra"
      Environment = "dev"
      ManagedBy   = "terraform"
    }
  }
}  