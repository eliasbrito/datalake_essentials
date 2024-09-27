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
  default     = "sal"
}