######################################################################################################################
# SETUP DE PROVIDER
######################################################################################################################
terraform {
  required_version = ">= 1.1.0, < 2.0.0"
  required_providers {
    # aws = "~> 4.0.0"
    aws = "~> 5.61.0"
  }
}

module "workspace" {
  source         = "../../modules/workspace"
  workspace_name = terraform.workspace
}

provider "aws" {
  region = var.aws_region
  default_tags {
    tags = module.workspace.default_tags
  }
}
