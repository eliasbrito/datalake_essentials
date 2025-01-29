######################################################################################################################
# VARIABLES
######################################################################################################################

variable "aws_region" {
  description = "The AWS region to work in"
  type        = string
  default     = "us-east-1"
}

variable "customer_name" {
  description = "Customer project name for backend prefix"
  type        = string
  default     = "datalake-essentials"
}
