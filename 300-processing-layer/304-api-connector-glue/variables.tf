#------------------------------------------------------------------------------
# Variables - Globais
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

#------------------------------------------------------------------------------
# Variables - Motor AWS Glue Python Shell (FinOps e Capacidade)
#------------------------------------------------------------------------------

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

variable "glue_max_concurrent_runs" {
  description = "Quantidade máxima de APIs que este conector genérico pode extrair ao mesmo tempo em paralelo"
  type        = number
  default     = 5
}

variable "glue_max_retries" {
  description = "Número máximo de novas tentativas automáticas do Glue caso uma execução falhe"
  type        = number
  default     = 0
}

#------------------------------------------------------------------------------
# Variables - Código Python e Bibliotecas
#------------------------------------------------------------------------------

variable "script_file_name" {
  description = "Nome do arquivo Python do conector salvo na pasta scripts/ do bucket support"
  type        = string
  default     = "generic_api_script.py"
}

variable "additional_python_modules" {
  description = "Bibliotecas Python leves extras instaladas além do pacote analytics nativo (ex: requests)"
  type        = list(string)
  default     = ["requests"]
}