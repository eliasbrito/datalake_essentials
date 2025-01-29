variable "aws_region" {
  description = "The AWS region to work in"
  type        = string
  default     = "us-west-2"
}

variable "azs" {
  type    = list(string)
  default = ["us-west-2a", "us-west-2b"]
}