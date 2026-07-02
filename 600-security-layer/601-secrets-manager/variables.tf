#------------------------------------------------------------------------------
# Variables Globais
#------------------------------------------------------------------------------
variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "project_name" {
  type    = string
  default = "DataLake Essentials"
}

#------------------------------------------------------------------------------
# Variables do Módulo
#------------------------------------------------------------------------------
variable "secrets_name" {
  description = "Default secrets name"
  type        = string
  default     = "source/database"
}