#------------------------------------------------------------------------------
# Variables - Globais e Orquestração
#------------------------------------------------------------------------------

variable "aws_region" {
  description = "Região da AWS onde a máquina de estados do Step Functions será criada"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Nome global do projeto para padronização de nomenclatura e tags"
  type        = string
  default     = "datalake-essentials"
}

variable "step_function_name" {
  description = "Nome base da máquina de estados do AWS Step Functions"
  type        = string
  default     = "datalake-pipeline"
}