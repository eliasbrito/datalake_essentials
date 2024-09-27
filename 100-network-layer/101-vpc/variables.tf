######################################################################################################################
# VARIABLES
######################################################################################################################
variable "aws_region" {
  description = "The AWS region to work in"
  type        = string
  default     = "us-east-1"
}

variable "azs" {
  type    = list(string)
  default = ["us-east-1a", "us-east-1b", "us-east-1c"]
}

variable "cidr" {
  type = string
}

variable "name" {
  type = string
}