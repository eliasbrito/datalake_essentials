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

variable "glue_python_version" {
  type        = string
  default     = "3"
  description = "The Python version for the Glue Job execution"
}

variable "glue_max_capacity" {
  type        = number
  default     = 0.0625
  description = "The maximum processing capacity (DPUs) allocated for the Glue Job"
}