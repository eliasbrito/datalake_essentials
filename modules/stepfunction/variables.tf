variable "name" {
  description = "Name of the stepfunction"
  type        = string
  default     = "datalake-stepfunctions"
}

variable "type" {
  description = "Type of stepfunction"
  type        = string
  default     = "STANDARD"
}

variable "aws_region" {
  default = "us-east-1"
}