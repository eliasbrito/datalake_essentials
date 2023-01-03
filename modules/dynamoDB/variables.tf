#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------
variable dynamodb_table_name {
  type        = string
  default     = "datalake-foundation-processing-control"
}

variable dynamodb_table_billing_mode {
  type        = string
  default     = "PAY_PER_REQUEST"
}

variable dynamodb_table_hash_key {
  type        = string
  default     = "pk"
}

variable dynamodb_table_hash_key_attribute_type {
  type        = string
  default     = "S"
}

variable dynamodb_table_range_key {
  type        = string
  default     = "sk"
}

variable dynamodb_table_range_key_attribute_type {
  type        = string
  default     = "S"
}