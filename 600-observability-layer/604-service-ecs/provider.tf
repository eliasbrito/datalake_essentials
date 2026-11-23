#------------------------------------------------------------------------------
# Setup the Provider
#------------------------------------------------------------------------------
terraform {
  required_version = ">= 1.1.0, < 2.0.0"
  required_providers {
<<<<<<<< HEAD:100-network/provider.tf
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
      Layer       = "100-network-layer" 
      Environment = terraform.workspace
    }
  }
}
========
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
>>>>>>>> e3a25e7074c5e4dbf23455a08cb3b575039e0200:600-observability-layer/604-service-ecs/provider.tf
