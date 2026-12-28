#------------------------------------------------------------------------------
# Setup the Provider
#------------------------------------------------------------------------------

terraform {
  required_version = ">= 1.11.0, < 2.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 4.0.0"
    }
    archive = {
      source  = "hashicorp/archive"
      version = ">= 2.2.0"
    }
  }
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = var.project_name
      Layer       = "300-processing-layer"
      Environment = terraform.workspace
    }
  }
}