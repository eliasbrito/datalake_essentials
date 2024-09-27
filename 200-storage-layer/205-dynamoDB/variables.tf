#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------
variable "aws_region" {
  default = "us-east-1"
}

variable dynamodb_table_name {
  description = "Table name"
  type        = string
  default     = "approvals-table"
}

variable dynamodb_table_hash_key {
  type        = string
  default     = "timestamp"
}