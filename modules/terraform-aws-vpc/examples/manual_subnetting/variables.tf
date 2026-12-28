variable "aws_region" {
  description = "A região da AWS na qual trabalhar"
  type        = string
  default     = "us-west-1"
}

variable "azs" {
  type    = list(string)
  default = ["us-west-1a", "us-west-1b"]
}