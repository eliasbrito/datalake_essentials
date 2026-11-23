<<<<<<< HEAD:000-foundation/provider.tf
#------------------------------------------------------------------------------
# Setup the Provider
#------------------------------------------------------------------------------
terraform {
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
      Project     = var.project_name
      Layer       = "000-foundation-layer" 
      Environment = terraform.workspace
    }
  }
}
=======
######################################################################################################################
# SETUP DE PROVIDER
######################################################################################################################
terraform {
  required_version = ">= 1.1.0, < 2.0.0"
  required_providers {
    aws = "~> 4.0.0"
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
>>>>>>> e3a25e7074c5e4dbf23455a08cb3b575039e0200:200-storage-layer/202-s3-logging/provider.tf
