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
### BUCKET NAME
variable "bucket_prefix" {
  type        = string
  default     = ""
}
### VERSIONING
variable  "enable_versioning" {
  type        = string
  default     = "Enabled"
}

### LOGGING
variable  "enable_logging" {
  type        = string
  default     = ""
}

### ACL
variable  "bucket_acl" {
  type        = string
  default     = ""
}

### BUCKET POLICY
variable  "bucket_policy" {
  type        = string
  default     = ""
}

### EVENT EVENTBRIDGE
variable  "events_eventbridge" {
  type        = string
  default     = false
}