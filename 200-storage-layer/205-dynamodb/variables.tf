######################################################################################################################
# VARIABLES
######################################################################################################################
variable "aws_region" {
  description = "AWS region."
  type        = string
  default     = "us-east-1"
}

variable "dynamodb_table_name" {
  description = "Table name"
  type        = string
  default     = "config-ingestion-tables"
}

variable "dynamodb_table_hash_key" {
  description = "Specifies the hash key (partition key) for the DynamoDB table."
  type        = string
  default     = "pk"
}

variable "dynamodb_table_range_key" {
  description = "Specifies the range key (sort key) for the DynamoDB table."
  type        = string
  default     = "sk"
}

variable "dynamodb_table_billing_mode" {
  description = "Billing Mode."
  type        = string
  default     = "PAY_PER_REQUEST"
}

variable "dynamodb_table_range_key_attribute_type" {
  description = "Range Key Attribute Type."
  type        = string
  default     = "S"
}

variable "dynamodb_table_hash_key_attribute_type" {
  description = "Hash Key Attribute Type."
  type        = string
  default     = "S"
}

