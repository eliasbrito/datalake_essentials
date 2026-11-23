variable "aws_region" {
  description = "AWS region."
  type        = string
  default     = "us-east-1"
}

variable "iam_user" {
  description = "IAM OpenMetadata ingestion user"
  type        = string
  default     = "openmetadata-ingestion-user"
}
