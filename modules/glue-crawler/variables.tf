#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------
#Databases
variable "consumer_bucket_name" {
  type        = string
  default     = ""
}

variable "consumer_bucket_arn" {
  type        = string
  default     = ""
}

variable "consumer_crawler_database" {
  type        = string
  default     = "consumer"
} 

#Crawler name
variable "consumer_crawler_name" {
  type        = string
  default     = "consumer"
}

#Table prefix
variable "consumer_crawler_table_prefix" {
  type        = string
  default     = ""
}

variable "consumer_crawler_targets" {
  type        = any
  default     = []
}