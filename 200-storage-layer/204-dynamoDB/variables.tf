#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------
variable dynamodb_table_name {
  description = "Table name"
  type        = string
  default     = "datalake-foundation-processing-control"
}

variable dynamodb_table_billing_mode {
  description = "Billing Mode"
  type        = string
  default     = "PAY_PER_REQUEST"
}

variable dynamodb_table_hash_key {
  description = "Hash Key"
  type        = string
  default     = "pk"
}

variable dynamodb_table_hash_key_attribute_type {
  description = "Hash Key Attribute Type"
  type        = string
  default     = "S"
}

variable dynamodb_table_range_key {
  description = "Range Key"
  type        = string
  default     = "sk"
}

variable dynamodb_table_range_key_attribute_type {
  description = "Range Key Attribute Type"
  type        = string
  default     = "S"
}