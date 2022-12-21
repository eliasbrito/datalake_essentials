#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------
variable "aws_region" {}
# BUCKET NAME
variable "logging_bucket_prefix" {}
variable "support_bucket_prefix" {}
variable "raw_bucket_prefix" {}
variable "cleaned_bucket_prefix" {}
variable "curated_bucket_prefix" {}
#VERSIONING
variable support_enable_versioning {}
variable raw_enable_versioning {}
variable cleaned_enable_versioning {}
variable curated_enable_versioning {}