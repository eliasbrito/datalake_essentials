variable "aws_region" {
  description = "AWS region."
  type        = string
  default     = "us-east-1"
}

variable "rds_username" {
  description = "The OpenMetadata database user"
  type        = string
  default     = "openmetadata_admin"
}
