#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------

variable "project_name" {
  description = "Nome global do projeto para padronização de nomenclatura"
  type        = string
  default     = "datalake-essentials"
}

variable "name" {
  description = "Nome base da Step Function (ex: datalake-pipeline)"
  type        = string
}

variable "type" {
  description = "Tipo da Step Function: STANDARD (fluxos longos e auditáveis) ou EXPRESS (fluxos ultrarrápidos)"
  type        = string
  default     = "STANDARD"
}

variable "state_machine_definition" {
  description = "Texto JSON contendo o fluxograma completo (Amazon States Language) da máquina de estados"
  type        = string
}

variable "glue_job_arns_to_allow" {
  description = "Lista de ARNs de Glue Jobs que esta Step Function tem permissão para executar"
  type        = list(string)
  default     = []
}

variable "glue_crawler_arns_to_allow" {
  description = "Lista de ARNs de Glue Crawlers que esta Step Function tem permissão para executar"
  type        = list(string)
  default     = []
}

variable "lambda_arns_to_allow" {
  description = "Lista de ARNs de funções AWS Lambda que esta Step Function tem permissão para acionar"
  type        = list(string)
  default     = []
}