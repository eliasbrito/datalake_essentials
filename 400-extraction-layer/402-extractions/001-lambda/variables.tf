######################################################################################################################
# VARIABLES
######################################################################################################################
variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}


variable "role_cross_account_dynamodb" {
  description = "Role arn to access DynamoDB tables in the other account"
  type        = string
  default     = "arn:aws:iam::339712989384:role/role-dynamodb-lambda"
}

variable "extraction_memory_size" {
  description = "Specifies the amount of memory allocated to the Lambda function."
  type        = string
  default     = 512
}

variable "extraction_timeout" {
  description = "Sets the maximum allowed runtime for the Lambda function, in seconds. If the function exceeds this limit, it will be terminated. Valid values range from 1 to 900 seconds."
  type        = string
  default     = 100
}



locals {
  # Usa o workspace atual ou "dev" como padrão
  environment = terraform.workspace == "default" ? "dev" : terraform.workspace

  # Configurações específicas por ambiente
  env_config = {
    dev = {
      # Variaveis de dev
      extraction_memory_size = 512
      extraction_timeout     = 100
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
