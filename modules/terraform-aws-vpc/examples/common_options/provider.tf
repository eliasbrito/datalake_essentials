terraform {
  required_version = ">= 0.14.9"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 3.38"
    }
  }
}

provider "aws" {
  # profile = "853202365172_AWSAdministratorAccess"
  region = var.aws_region
}