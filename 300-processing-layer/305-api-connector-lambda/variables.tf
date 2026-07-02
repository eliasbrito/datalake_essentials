#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------

variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "project_name" {
  type    = string
  default = "DataLake Essentials"
}

variable "lambda_runtime" {
  type        = string
  default     = "python3.11"
  description = "The runtime environment for the Lambda function"
}

variable "lambda_timeout" {
  type        = number
  default     = 300
  description = "The maximum amount of time (in seconds) that the Lambda function can run"
}

variable "lambda_memory_size" {
  type        = number
  default     = 128
  description = "Amount of memory (in MB) allocated for the Lambda function"
}