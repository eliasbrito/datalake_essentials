#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------

variable "aws_region" {
  type        = string
  description = "Região da AWS para o deploy"
  default     = "us-east-1"
}

variable "project_name" {
  type        = string
  description = "Nome global do projeto"
  default     = "DataLake Essentials"
}

variable "query_tables" {
  type        = list(string)
  description = "Lista das tabelas de query que vão receber permissão automática"
  default     = ["query_1", "query_2", "query_3", "query_4", "query_5", "query_6", "query_7", "query_8"]
}