#------------------------------------------------------------------------------
# Setup the Provider
#------------------------------------------------------------------------------

terraform {
  backend "s3" {}
  required_version = ">= 1.1.0, < 2.0.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 4.0.0"
    }
  }
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = "DataLake Essentials"
      Layer       = "700-finops-layer" 
      Environment = terraform.workspace
    }
  }
}