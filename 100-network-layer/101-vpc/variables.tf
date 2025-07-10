######################################################################################################################
# VARIABLES
######################################################################################################################
variable "aws_region" {
  description = "The AWS region to work in"
  type        = string
  default     = "us-east-1"
}

variable "azs" {
  type    = list(string)
  default = ["us-east-1a", "us-east-1b", "us-east-1c"]
}

# variable "cidr" {
#   type = string
# }

# variable "name" {
#   type = string
# }

locals {
  # Usa o workspace atual ou "dev" como padrão
  environment = terraform.workspace == "default" ? "dev" : terraform.workspace

  # Configurações específicas por ambiente
  env_config = {
    dev = {
      # Variaveis de dev
      cidr = "10.1.0.0/16"
      name = "network"
    }
    staging = {
      # Variaveis de staging
      cidr = ""
      name = ""
    }
    prod = {
      # Variaveis de prod
      cidr = ""
      name = ""
    }
  }

  # Obtém a configuração do ambiente atual ou usa dev como padrão
  current_env_config = lookup(local.env_config, local.environment, local.env_config.dev)
}