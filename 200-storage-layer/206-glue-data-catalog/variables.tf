######################################################################################################################
# VARIABLES
######################################################################################################################
variable "aws_region" {
  description = "AWS region."
  type        = string
  default     = "us-east-1"
}

# DATABASE NAME
variable "cleaned_crawler_database_name" {
  description = "Glue database name"
  type        = string
  default     = "cleaned"
}
variable "curated_crawler_database_name" {
  description = "Glue database name"
  type        = string
  default     = "curated"
}

# CRAWLER NAME
variable "cleaned_crawler_name" {
  description = "Glue crawler name"
  type        = string
  default     = "cleaned"
}
variable "curated_crawler_name" {
  description = "Glue crawler name"
  type        = string
  default     = "curated"
}

# TABLE PREFIX
variable "cleaned_crawler_table_prefix" {
  description = "Table prefix"
  type        = string
  default     = ""
}
variable "curated_crawler_table_prefix" {
  description = "Table prefix"
  type        = string
  default     = ""
}

# TARGETS
variable "cleaned_crawler_targets" {
  description = "Buckets target paths"
  type        = any
  default     = ["cleaned/"]
}
variable "curated_crawler_targets" {
  description = "Buckets target paths"
  type        = any
  default     = ["curated/"]
}