variable "aws_region" {
  description = "AWS region."
  type        = string
  default     = "us-east-1"
}

variable "prefix" {
  type    = string
  default = "efs-openmetadata"
}

variable "private_subnets_cidr_blocks" {
  description = "The private_subnets_cidr_blocks"
  type        = list(string)
}