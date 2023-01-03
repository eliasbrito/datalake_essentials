#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------
#Databases
variable "cleaned_crawler_database" {
  description = "Glue database name"
  type        = string
  default     = "cleaned"
}
variable "curated_crawler_database" {
  description = "Glue database name"
  type        = string
  default     = "curated"
}

#Crawler name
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

#Table prefix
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

#Targets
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