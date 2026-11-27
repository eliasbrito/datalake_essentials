#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------

variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "project_name" {
  type    = string
  default = "datalake-essentials"
}

variable "step_function_name" {
  description = "Nome da máquina de estados do Step Functions"
  type        = string
  default     = "datalake-pipeline"
}