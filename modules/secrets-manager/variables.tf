#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------
variable "aws_region" {
  description = "The AWS region to work in"
  type        = string
  default     = "us-east-1"
}
variable "organization_prefix" {
    type = string
    default  = "datalake-template"
}
variable "secrets_name" {
    type = string
    default  = "dev/source/database"
}