<<<<<<<< HEAD:300-processing-layer/304-api-connector-glue/provider.tf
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
      Layer       = "300-processing-layer" # 
      Environment = terraform.workspace
    }
  }
}
========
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
  source         = "../../modules/workspace"
  workspace_name = terraform.workspace
}

provider "aws" {
  region = var.aws_region
  default_tags {
    tags = module.workspace.default_tags
  }
}
>>>>>>>> e3a25e7074c5e4dbf23455a08cb3b575039e0200:600-observability-layer/603-database-rds/provider.tf
