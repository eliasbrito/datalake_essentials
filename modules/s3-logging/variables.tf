######################################################################################################################
# VARIABLES
######################################################################################################################
variable "aws_region" {
  type        = string
  default     = ""
}
variable "account_id" {
  description = ""
  type        = string
  default     = ""
}
# BUCKET NAME
variable "logging_bucket_prefix" {
  type        = string
  default     = "sal"
}