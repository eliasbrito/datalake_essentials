#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------
#Databases
variable "cleaned_crawler_database" {
  type        = string
  default     = "cleaned"
}
variable "curated_crawler_database" {
  type        = string
  default     = "curated"
}

#Crawler name
variable "cleaned_crawler_name" {
  type        = string
  default     = "cleaned"
}
variable "curated_crawler_name" {
  type        = string
  default     = "curated"
}

#Table prefix
variable "cleaned_crawler_table_prefix" {
  type        = string
  default     = ""
}
variable "curated_crawler_table_prefix" {
  type        = string
  default     = ""
}

#Targets
variable "cleaned_crawler_targets" {
  type        = any
  default     = ["cleaned/"]
}
variable "curated_crawler_targets" {
  type        = any
  default     = ["curated/"]
}