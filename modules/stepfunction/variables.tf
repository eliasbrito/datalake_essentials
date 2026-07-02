#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------

variable "project_name" {
  description = "Nome do projeto para padronização"
  type        = string
}

variable "name" {
  description = "Nome base da Step Function"
  type        = string
}

variable "type" {
  description = "Tipo da Step Function (STANDARD ou EXPRESS)"
  type        = string
  default     = "STANDARD"
}

variable "state_machine_definition" {
  description = "String JSON contendo a definição completa (Amazon States Language) da máquina de estados"
  type        = string
}

variable "glue_job_arns_to_allow" {
  description = "Lista de ARNs de Glue Jobs que esta Step Function tem permissão para executar"
  type        = list(string)
}

variable "glue_crawler_arns_to_allow" {
  description = "Lista de ARNs de Glue Crawlers que esta Step Function tem permissão para executar"
  type        = list(string)
}