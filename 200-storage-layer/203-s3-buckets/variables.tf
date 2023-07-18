#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------
variable "aws_region" {
  description = "The AWS region to work in"
  type        = string
  default     = "us-east-1"
}
variable "account_id" {
  description = ""
  type        = string
  default     = ""
}

### BUCKET NAME
variable "support_bucket_prefix" {
  description = "Support bucket name"
  type        = string
  default     = "support"
}
variable "landing_bucket_prefix" {
  description = "Landing bucket name"
  type        = string
  default     = "landing"
}
variable "raw_bucket_prefix" {
  description = "Raw bucket name"
  type        = string
  default     = "raw"
}
variable "standard_bucket_prefix" {
  description = "Standard bucket name"
  type        = string
  default     = "standard"
}
variable "consumer_bucket_prefix" {
  description = "Consumer bucket name"
  type        = string
  default     = "consumer"
}

### VERSIONING
variable "support_enable_versioning" {
  description = "Enable Versioning"
  type        = string
  default     = "Enabled"
}
variable "landing_enable_versioning" {
  description = "Enable Versioning"
  type        = string
  default     = "Enabled"
}
variable "raw_enable_versioning" {
  description = "Enable Versioning"
  type        = string
  default     = "Enabled"
}
variable "standard_enable_versioning" {
  description = "Enable Versioning"
  type        = string
  default     = "Enabled"
}
variable "consumer_enable_versioning" {
  description = "Enable Versioning"
  type        = string
  default     = "Enabled"
}

### LOGGING
variable "support_enable_logging" {
  description = "Enable logging"
  type        = string
  default     = "Enabled"
}
variable "landing_enable_logging" {
  description = "Enable logging"
  type        = string
  default     = "Enabled"
}
variable "raw_enable_logging" {
  description = "Enable logging"
  type        = string
  default     = "Enabled"
}
variable "standard_enable_logging" {
  description = "Enable logging"
  type        = string
  default     = "Enabled"
}
variable "consumer_enable_logging" {
  description = "Enable logging"
  type        = string
  default     = "Enabled"
}

### ACL
variable  "support_bucket_acl" {
  description = "Valid values are private, public-read, public-read-write, aws-exec-read, authenticated-read, log-delivery-write and null to disable ACL"
  type        = string
  default     = "log-delivery-write"
}
variable  "landing_bucket_acl" {
  description = "Valid values are private, public-read, public-read-write, aws-exec-read, authenticated-read, log-delivery-write and null to disable ACL"
  type        = string
  default     = null
}
variable  "raw_bucket_acl" {
  description = "Valid values are private, public-read, public-read-write, aws-exec-read, authenticated-read, log-delivery-write and null to disable ACL"
  type        = string
  default     = "log-delivery-write"
}
variable  "standard_bucket_acl" {
  description = "Valid values are private, public-read, public-read-write, aws-exec-read, authenticated-read, log-delivery-write and null to disable ACL"
  type        = string
  default     = "log-delivery-write"
}
variable  "consumer_bucket_acl" {
  description = "Valid values are private, public-read, public-read-write, aws-exec-read, authenticated-read, log-delivery-write and null to disable ACL"
  type        = string
  default     = "log-delivery-write"
}

### BUCKET POLICY
variable  "support_bucket_policy_path" {
  description = "This variable should only be filled in if it is necessary to create a bucket policy"
  type        = string
  default     = null
}
variable  "landing_bucket_policy_path" {
  description = "This variable should only be filled in if it is necessary to create a bucket policy"
  type        = string
  default     = "./bucket_policies/landing_bucket_policy.json"
}
variable  "raw_bucket_policy_path" {
  description = "This variable should only be filled in if it is necessary to create a bucket policy"
  type        = string
  default     = null
}
variable  "standard_bucket_policy_path" {
  description = "This variable should only be filled in if it is necessary to create a bucket policy"
  type        = string
  default     = null
}
variable  "consumer_bucket_policy_path" {
  description = "This variable should only be filled in if it is necessary to create a bucket policy"
  type        = string
  default     = null
}