#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------

variable "project_name" {
  description = "Nome do projeto global"
  type        = string
  default     = "DataLake Essentials"
}

variable "query_tables" {
  description = "Lista de tabelas de query para permissão automática no Lake Formation"
  type        = list(string)
  default     = ["query_1", "query_2", "query_3", "query_4", "query_5", "query_6", "query_7", "query_8"]
}