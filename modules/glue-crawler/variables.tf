#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------

variable "security_configuration_name" {
  description = "Nome da configuração de segurança (KMS) associada ao Glue Crawler"
  type        = string
  default     = null
}

#Databases
variable "bucket_name" {
  type        = string
  default     = ""
}

variable "bucket_arn" {
  type        = string
  default     = ""
}

variable "crawler_database_name" {
  type        = string
  default     = ""
} 

#Crawler name
variable "crawler_name" {
  type        = string
  default     = ""
}

#Crawler role
variable "crawler_role" {
  type        = string
  default     = ""
}

#Table prefix
variable "crawler_table_prefix" {
  type        = string
  default     = ""
}

variable "crawler_targets" {
  type        = any
  default     = []
}