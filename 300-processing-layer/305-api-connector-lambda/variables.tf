#------------------------------------------------------------------------------
# Variables - Globais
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

#------------------------------------------------------------------------------
# Variables - Motor AWS Lambda (Performance e FinOps)
#------------------------------------------------------------------------------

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
  description = "Quantidade de memória RAM em MB alocada para o Lambda (256 MB equilibra velocidade e custo)"
  type        = number
  default     = 256
}

variable "log_retention_days" {
  description = "Quantidade de dias que os logs do Lambda ficam guardados no CloudWatch antes de expirar (FinOps)"
  type        = number
  default     = 30
}

variable "extra_layer_arns" {
  description = "Lista opcional de ARNs de Lambda Layers adicionais (ex: AWSSDKPandas ou biblioteca requests)"
  type        = list(string)
  default     = []
}