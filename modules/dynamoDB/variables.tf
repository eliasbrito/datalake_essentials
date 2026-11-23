#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------

variable "kms_key_arn" {
  description = "ARN da Chave KMS da Fundação para encriptar a tabela"
  type        = string
  default     = null
}

variable "dynamodb_table_name" {
  type        = string
  default     = "dynamodb_table"
}

variable "dynamodb_table_hash_key" {
  type        = string
  default     = "hash_key"
}

variable "dynamodb_table_hash_key_attribute_type" {
  type        = string
  default     = "S"
}

variable "dynamodb_table_billing_mode" {
  description = "Billing Mode"
  type        = string
  default     = "PAY_PER_REQUEST"
}

variable "dynamodb_table_range_key" {
  description = "Range Key"
  type        = string
  default     = "table_name"
}

variable "dynamodb_table_range_key_attribute_type" {
  description = "Range Key Attribute Type"
  type        = string
  default     = "S"
}