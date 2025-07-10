######################################################################################################################
# VARIABLES
######################################################################################################################
variable "aws_region" {
  description = "The AWS region to work in"
  type        = string
  default     = "us-east-1"
}
variable "account_id" {
  description = ""
  type        = string
  default     = ""
}

### BUCKET NAME
variable "logging_bucket_prefix" {
  description = "Logging bucket name"
  type        = string
  default     = "log"
}

locals {
  # Usa o workspace atual ou "dev" como padrão
  environment = terraform.workspace == "default" ? "dev" : terraform.workspace

  # Configurações específicas por ambiente
  env_config = {
    dev = {
      # Variaveis de dev
    }
    staging = {
      # Variaveis de staging
    }
    prod = {
      # Variaveis de prod
    }
  }

  # Obtém a configuração do ambiente atual ou usa dev como padrão
  current_env_config = lookup(local.env_config, local.environment, local.env_config.dev)
}