#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------

variable "aws_region" {
  type        = string
  description = "AWS Region"
  default     = "us-east-1"
}

variable "global_limit" {
  type        = string
  description = "Maximum monthly budget limit for the entire Data Lake"
}

variable "layer_200_limit" {
  type        = string
  description = "Maximum monthly budget limit for the Storage Layer (S3)"
}

variable "layer_300_limit" {
  type        = string
  description = "Maximum monthly budget limit for the Processing Layer (Glue/DMS)"
}

variable "layer_400_limit" {
  type        = string
  description = "Maximum monthly budget limit for the Orchestration Layer (Step Functions)"
}

variable "layer_500_limit" {
  type        = string
  description = "Maximum monthly budget limit for the Visualization Layer (Athena/QuickSight)"
}

variable "cloudwatch_limit" {
  type        = string
  description = "Maximum monthly budget limit for CloudWatch Logs"
}

variable "alert_email" {
  type        = string
  description = "Email address that will receive the budget alert notifications"
}