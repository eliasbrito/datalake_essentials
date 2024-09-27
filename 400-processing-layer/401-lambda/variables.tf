######################################################################################################################
# VARIABLES
######################################################################################################################
variable "aws_region" {
  default = "us-east-1"
}

variable "support_bucket_arn" {
  description = "Support bucket arn"
  type        = string
  default     = "support"
}

variable "support_bucket_name" {
  description = "Support bucket name"
  type        = string
  default     = "support"
}

variable "raw_bucket_arn" {
  description = "Raw bucket arn"
  type        = string
  default     = "raw"
}

variable "raw_bucket_name" {
  description = "Raw bucket name"
  type        = string
  default     = "raw"
}


