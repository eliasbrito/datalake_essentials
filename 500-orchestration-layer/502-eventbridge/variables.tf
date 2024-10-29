#######################################################################################
# VARIABLES
#######################################################################################
variable "aws_region" {
  description = "The AWS region to work in"
  type        = string
  default     = "us-east-1"
}

variable "schedule_name" {
  description = "EventBridge rule name"
  type        = string
  default     = "rule-eventbridge-target-stepfunctions"
}

variable "schedule_expression" {
  description = "EventBridge schedule"
  type        = string
  default     = "cron(0 4 * * ? *)"
}

variable "schedule_expression_timezone" {
  description = "EventBridge schedule timezone"
  type        = string
  default     = "America/Sao_Paulo"
}

