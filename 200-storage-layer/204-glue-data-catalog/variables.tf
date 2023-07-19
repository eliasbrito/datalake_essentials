variable "aws_region" {
  description = "AWS region."
  type        = string
  default     = "sa-east-1"
}

variable "consumer_crawler_targets" {
  type        = any
  default     = ["corporativo/"]
}