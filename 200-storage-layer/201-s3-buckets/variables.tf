######################################################################################################################
# VARIABLES
######################################################################################################################
variable "aws_region" {
  description = "A região da AWS"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "O nome global do projeto para tagueamento"
  type        = string
  default     = "datalake-essentials"
}

### BUCKET NAME
variable "raw_bucket_prefix" {
  description = "Nome do bucket raw"
  type        = string
  default     = "raw"
}
variable "cleaned_bucket_prefix" {
  description = "Nome do bucket cleaned"
  type        = string
  default     = "cleaned"
}
variable "curated_bucket_prefix" {
  description = "Nome do bucket padrão"
  type        = string
  default     = "curated"
}
variable "support_bucket_prefix" {
  description = "Nome do bucket de suporte"
  type        = string
  default     = "support"
}

### VERSIONING
variable "raw_enable_versioning" {
  description = "Habilitar versionamento"
  type        = string
  default     = "Enabled"
}
variable "cleaned_enable_versioning" {
  description = "Habilitar versionamento"
  type        = string
  default     = "Enabled"
}
variable "curated_enable_versioning" {
  description = "Habilitar versionamento"
  type        = string
  default     = "Enabled"
}
variable "support_enable_versioning" {
  description = "Habilitar versionamento"
  type        = string
  default     = "Enabled"
}

### LOGGING
variable "raw_enable_logging" {
  description = "Habilitar registro de logs"
  type        = string
  default     = "Enabled"
}
variable "cleaned_enable_logging" {
  description = "Habilitar registro de logs"
  type        = string
  default     = "Enabled"
}
variable "curated_enable_logging" {
  description = "Habilitar registro de logs"
  type        = string
  default     = "Enabled"
}
variable "support_enable_logging" {
  description = "Habilitar registro de logs"
  type        = string
  default     = "Enabled"
}

### ACL
variable "raw_bucket_acl" {
  description = "Os valores válidos são private, public-read, public-read-write, aws-exec-read, authenticated-read, log-delivery-write e null para desabilitar a ACL"
  type        = string
  default     = "log-delivery-write"
}
variable "cleaned_bucket_acl" {
  description = "Os valores válidos são private, public-read, public-read-write, aws-exec-read, authenticated-read, log-delivery-write e null para desabilitar a ACL"
  type        = string
  default     = null
}
variable "curated_bucket_acl" {
  description = "Os valores válidos são private, public-read, public-read-write, aws-exec-read, authenticated-read, log-delivery-write e null para desabilitar a ACL"
  type        = string
  default     = "log-delivery-write"
}
variable "support_bucket_acl" {
  description = "Os valores válidos são private, public-read, public-read-write, aws-exec-read, authenticated-read, log-delivery-write e null para desabilitar a ACL"
  type        = string
  default     = "log-delivery-write"
}

### BUCKET POLICY
variable "raw_bucket_policy_path" {
  description = "Esta variável só deve ser preenchida caso seja necessário criar uma política de bucket"
  type        = string
  default     = null
}
variable "cleaned_bucket_policy_path" {
  description = "Esta variável só deve ser preenchida caso seja necessário criar uma política de bucket"
  type        = string
  default     = null
}
variable "curated_bucket_policy_path" {
  description = "Esta variável só deve ser preenchida caso seja necessário criar uma política de bucket"
  type        = string
  default     = null
}
variable "support_bucket_policy_path" {
  description = "Esta variável só deve ser preenchida caso seja necessário criar uma política de bucket"
  type        = string
  default     = null
}

### EVENT EVENTBRIDGE
variable "raw_bucket_events_eventbridge" {
  description = "Esta variável só deve ser preenchida caso seja necessário criar eventos para o EventBridge"
  type        = string
  default     = false
}
variable "cleaned_bucket_events_eventbridge" {
  description = "Esta variável só deve ser preenchida caso seja necessário criar eventos para o EventBridge"
  type        = string
  default     = false
}
variable "curated_bucket_events_eventbridge" {
  description = "Esta variável só deve ser preenchida caso seja necessário criar eventos para o EventBridge"
  type        = string
  default     = false
}
variable "support_bucket_events_eventbridge" {
  description = "Esta variável só deve ser preenchida caso seja necessário criar eventos para o EventBridge"
  type        = string
  default     = false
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

}