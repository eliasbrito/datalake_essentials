variable "aws_region" {
  description = "The AWS region to work in"
  type        = string
  default     = "us-west-1"
}

variable "azs" {
  type    = list(string)
  default = ["us-west-1a", "us-west-1b"]
}