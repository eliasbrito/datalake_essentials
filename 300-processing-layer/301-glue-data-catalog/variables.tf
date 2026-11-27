######################################################################################################################
# VARIABLES
######################################################################################################################
variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "project_name" {
  type    = string
  default = "datalake-essentials"
}

# DATABASE NAME
variable "cleaned_crawler_database_name" {
  description = "Nome do banco de dados do Glue"
  type        = string
  default     = "cleaned"
}
variable "curated_crawler_database_name" {
  description = "Nome do banco de dados do Glue"
  type        = string
  default     = "curated"
}

# CRAWLER NAME
variable "cleaned_crawler_name" {
  description = "Nome do crawler do Glue"
  type        = string
  default     = "cleaned"
}
variable "curated_crawler_name" {
  description = "Nome do crawler do Glue"
  type        = string
  default     = "curated"
}

# TABLE PREFIX
variable "cleaned_crawler_table_prefix" {
  description = "Prefixo da tabela"
  type        = string
  default     = ""
}
variable "curated_crawler_table_prefix" {
  description = "Prefixo da tabela"
  type        = string
  default     = ""
}

# TARGETS
variable "cleaned_crawler_targets" {
  description = "Caminhos de destino dos buckets"
  type        = list(string)
  default     = ["cleaned/"]
}
variable "curated_crawler_targets" {
  description = "Caminhos de destino dos buckets"
  type        = list(string)
  default     = ["curated/"]
}