#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------

variable "aws_region" {
  description = "A região da AWS onde a fundação será implementada"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "O nome global do projeto para tagueamento"
  type        = string
  default     = "datalake-essentials"
}