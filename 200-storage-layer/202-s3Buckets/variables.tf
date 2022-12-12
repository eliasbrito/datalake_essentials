#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------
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