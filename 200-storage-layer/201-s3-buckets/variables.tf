######################################################################################################################
# VARIABLES
######################################################################################################################
variable "aws_region" {
  description = "A região da AWS"
  type        = string
  default     = "us-east-1"
}

<<<<<<< HEAD:200-storage-layer/201-s3-buckets/variables.tf
variable "project_name" {
  description = "O nome global do projeto para tagueamento"
  type        = string
  default     = "DataLake Essentials"
}
=======
>>>>>>> e3a25e7074c5e4dbf23455a08cb3b575039e0200:200-storage-layer/203-s3-buckets/variables.tf

### BUCKET NAME
variable "raw_bucket_prefix" {
  description = "Raw bucket name"
  type        = string
  default     = "raw"
}
variable "cleaned_bucket_prefix" {
  description = "Cleaned bucket name"
  type        = string
  default     = "cleaned"
}
variable "curated_bucket_prefix" {
  description = "Standard bucket name"
  type        = string
  default     = "curated"
}
variable "support_bucket_prefix" {
  description = "Support bucket name"
  type        = string
  default     = "support"
}

### VERSIONING
variable "raw_enable_versioning" {
  description = "Enable Versioning"
  type        = string
  default     = "Enabled"
}
variable "cleaned_enable_versioning" {
  description = "Enable Versioning"
  type        = string
  default     = "Enabled"
}
variable "curated_enable_versioning" {
  description = "Enable Versioning"
  type        = string
  default     = "Enabled"
}
variable "support_enable_versioning" {
  description = "Enable Versioning"
  type        = string
  default     = "Enabled"
}

### LOGGING
variable "raw_enable_logging" {
  description = "Enable logging"
  type        = string
  default     = "Enabled"
}
variable "cleaned_enable_logging" {
  description = "Enable logging"
  type        = string
  default     = "Enabled"
}
variable "curated_enable_logging" {
  description = "Enable logging"
  type        = string
  default     = "Enabled"
}
variable "support_enable_logging" {
  description = "Enable logging"
  type        = string
  default     = "Enabled"
}

### ACL
variable "raw_bucket_acl" {
  description = "Valid values are private, public-read, public-read-write, aws-exec-read, authenticated-read, log-delivery-write and null to disable ACL"
  type        = string
  default     = "log-delivery-write"
}
variable "cleaned_bucket_acl" {
  description = "Valid values are private, public-read, public-read-write, aws-exec-read, authenticated-read, log-delivery-write and null to disable ACL"
  type        = string
  default     = null
}
variable "curated_bucket_acl" {
  description = "Valid values are private, public-read, public-read-write, aws-exec-read, authenticated-read, log-delivery-write and null to disable ACL"
  type        = string
  default     = "log-delivery-write"
}
variable "support_bucket_acl" {
  description = "Valid values are private, public-read, public-read-write, aws-exec-read, authenticated-read, log-delivery-write and null to disable ACL"
  type        = string
  default     = "log-delivery-write"
}

### BUCKET POLICY
variable "raw_bucket_policy_path" {
  description = "This variable should only be filled in if it is necessary to create a bucket policy"
  type        = string
  default     = null
}
variable "cleaned_bucket_policy_path" {
  description = "This variable should only be filled in if it is necessary to create a bucket policy"
  type        = string
  default     = null
}
variable "curated_bucket_policy_path" {
  description = "This variable should only be filled in if it is necessary to create a bucket policy"
  type        = string
  default     = null
}
variable "support_bucket_policy_path" {
  description = "This variable should only be filled in if it is necessary to create a bucket policy"
  type        = string
  default     = null
}

### EVENT EVENTBRIDGE
variable "raw_bucket_events_eventbridge" {
  description = "This variable should only be filled in if it is necessary to create events to EventBridge"
  type        = string
  default     = false
}
variable "cleaned_bucket_events_eventbridge" {
  description = "This variable should only be filled in if it is necessary to create events to EventBridge"
  type        = string
  default     = false
}
variable "curated_bucket_events_eventbridge" {
  description = "This variable should only be filled in if it is necessary to create events to EventBridge"
  type        = string
  default     = false
}
variable "support_bucket_events_eventbridge" {
  description = "This variable should only be filled in if it is necessary to create events to EventBridge"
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

  # Obtém a configuração do ambiente atual ou usa dev como padrão
  current_env_config = lookup(local.env_config, local.environment, local.env_config.dev)
}