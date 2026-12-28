variable "aws_region" {
  description = "A região da AWS na qual trabalhar"
  type        = string
  default     = "us-west-2"
}

variable "azs" {
  type    = list(string)
  default = ["us-west-2a", "us-west-2b"]
}