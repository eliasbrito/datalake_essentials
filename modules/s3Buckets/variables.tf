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

variable "logging_bucket_prefix" {}
variable "support_bucket_prefix" {}
variable "raw_bucket_prefix" {}
variable "cleaned_bucket_prefix" {}
variable "curated_bucket_prefix" {}