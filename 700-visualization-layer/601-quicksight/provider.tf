######################################################################################################################
# SETUP THE PROVIDER
######################################################################################################################

terraform {
  required_version = ">= 1.1.0, < 2.0.0"
  required_providers {
    aws = {
        source = "hashicorp/aws"
        version = ">= 4.0"
    }
    awscc = {
      source  = "hashicorp/awscc"
      version = "~> 0.24.0"
    }
  }
}
provider "awscc" {
  region = var.region
}

provider "aws" {
  region = var.region
}