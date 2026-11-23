
#------------------------------------------------------------------------------
# Setup the Provider
#------------------------------------------------------------------------------

terraform {
  backend "s3" {}

  required_version = ">= 1.1.0, < 2.0.0"
  required_providers {
    aws = {
        source  = "hashicorp/aws"
        version = ">= 4.0"
    }
    awscc = {
      source  = "hashicorp/awscc"
      version = "~> 0.24.0"
    }
  }
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = var.project_name
      Layer       = "500-visualization-layer" 
      Environment = terraform.workspace
    }
  }
}

provider "awscc" {
  region = var.aws_region
}