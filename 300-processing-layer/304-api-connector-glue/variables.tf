#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------

variable "aws_region" {
  description = "Região da AWS onde o conector será criado"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Nome global do projeto para padronização de nomenclatura e tags"
  type        = string
  default     = "datalake-essentials"
}

variable "glue_python_version" {
  description = "Versão do Python para execução no modo Glue Python Shell (recomendado 3.9)"
  type        = string
  default     = "3.9"
}

variable "glue_max_capacity" {
  description = "Capacidade de processamento em DPUs para o Python Shell (aceita 0.0625 ou 1.0)"
  type        = number
  default     = 0.0625
}

variable "glue_timeout" {
  description = "Tempo máximo em minutos que o Glue Job pode rodar antes de ser interrompido automaticamente"
  type        = number
  default     = 60
}