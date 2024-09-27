######################################################################################################################
# VARIABLES
######################################################################################################################
variable "lambda_ingestion_sg_name" {
  type    = string
  default = "lambda-ingestion-sg"
}

variable "ecs_full_load_name" {
  type    = string
  default = "ecs-full-load"
}

variable "aws_region" {
  description = "The AWS region to work in"
  type        = string
  default     = "us-east-1"
}
