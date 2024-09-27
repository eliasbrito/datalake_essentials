######################################################################################################################
# VARIABLES
######################################################################################################################
variable "aws_region" {
  description = "The AWS region to work in"
  type        = string
  default     = "us-east-1"
}

variable "connection_type_name" {
  description = "Connection database type name"
  type        = string
  default     = "mysql"
}

variable "secret_secrets_manager_name" {
  description = "AWS Secrets Manager secret name"
  type        = string
  default     = "<secrets_manager_secret_name>"
}
