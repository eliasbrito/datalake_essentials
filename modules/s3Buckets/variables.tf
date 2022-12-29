#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------
variable "aws_region" {
  type        = string
  default     = "us-east-1"
}

# BUCKET NAME
variable "logging_bucket_prefix" {
  type        = string
  default     = "sal"
}
variable "support_bucket_prefix" {
  type        = string
  default     = "support"
}
variable "raw_bucket_prefix" {
  type        = string
  default     = "raw"
}
variable "cleaned_bucket_prefix" {
  type        = string
  default     = "cleaned"
}
variable "curated_bucket_prefix" {
  type        = string
  default     = "curated"
}


# VERSIONING
variable support_enable_versioning {
  type        = string
  default     = "Enabled"
}
variable raw_enable_versioning {
  type        = string
  default     = "Enabled"
}
variable cleaned_enable_versioning {
  type        = string
  default     = "Enabled"
}
variable curated_enable_versioning {
  type        = string
  default     = "Enabled"
}