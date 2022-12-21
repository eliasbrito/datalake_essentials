#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------
variable "aws_region" {
  description = "The AWS region to work in"
  type        = string
  default     = "us-east-1"
}

# BUCKET NAME
variable "logging_bucket_prefix" {
  description = "Logging bucket name"
  type        = string
  default     = "sal"
}
variable "support_bucket_prefix" {
  description = "Support bucket name"
  type        = string
  default     = "support"
}
variable "raw_bucket_prefix" {
  description = "Raw bucket name"
  type        = string
  default     = "raw"
}
variable "cleaned_bucket_prefix" {
  description = "Cleaned bucket name"
  type        = string
  default     = "cleaned"
}
variable "curated_bucket_prefix" {
  description = "Curated bucket name"
  type        = string
  default     = "curated"
}


# VERSIONING
variable support_enable_versioning {
  description = "Enable Versioning"
  type        = string
  default     = "Enabled"
}
variable raw_enable_versioning {
  description = "Enable Versioning"
  type        = string
  default     = "Enabled"
}
variable cleaned_enable_versioning {
  description = "Enable Versioning"
  type        = string
  default     = "Enabled"
}
variable curated_enable_versioning {
  description = "Enable Versioning"
  type        = string
  default     = "Enabled"
}