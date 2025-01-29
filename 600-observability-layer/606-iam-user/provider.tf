#------------------------------------------------------------------------------
# Setup the Provider
#------------------------------------------------------------------------------
terraform {
  required_version = ">= 1.1.0, < 2.0.0"
  required_providers {
    aws = "~> 5.75.1"
  }
}

module "workspace" {
  source         = "../../../modules/workspace"
  workspace_name = terraform.workspace
}

provider "aws" {
  region = var.aws_region
  default_tags {
    tags = module.workspace.default_tags
  }
}