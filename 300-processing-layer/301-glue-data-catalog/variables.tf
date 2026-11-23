<<<<<<<< HEAD:300-processing-layer/301-glue-data-catalog/variables.tf
#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------

========
######################################################################################################################
# VARIABLES
######################################################################################################################
>>>>>>>> e3a25e7074c5e4dbf23455a08cb3b575039e0200:200-storage-layer/206-glue-data-catalog/variables.tf
variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "project_name" {
  type    = string
  default = "DataLake Essentials"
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
  type        = list(string)
  default     = ["cleaned/"]
}
variable "curated_crawler_targets" {
  description = "Buckets target paths"
  type        = list(string)
  default     = ["curated/"]
}