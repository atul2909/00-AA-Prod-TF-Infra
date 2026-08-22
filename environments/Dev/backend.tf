terraform {
  required_version = ">= 1.4"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket       = "terraform-stacksimplify-123"
    key          = "dev/terraform.tfstate"
    region       = "us-east-1"
    use_lockfile = true
    profile      = "devops"
  }
}

provider "aws" {
  region  = var.aws_region
  profile = "devops"
}