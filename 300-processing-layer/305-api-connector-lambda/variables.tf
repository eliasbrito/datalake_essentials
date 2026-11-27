#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------

variable "aws_region" {
  description = "Região da AWS onde a função Lambda será criada"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Nome global do projeto para padronização de nomenclatura e tags"
  type        = string
  default     = "datalake-essentials"
}

variable "lambda_runtime" {
  description = "Versão do ambiente Python usada para executar o código no Lambda"
  type        = string
  default     = "python3.12"
}

variable "lambda_timeout" {
  description = "Tempo máximo em segundos que o Lambda pode rodar antes de ser interrompido (máximo AWS: 900)"
  type        = number
  default     = 300
}

variable "lambda_memory_size" {
  description = "Quantidade de memória RAM em MB alocada para o Lambda (entre 128 e 10240)"
  type        = number
  default     = 128
}