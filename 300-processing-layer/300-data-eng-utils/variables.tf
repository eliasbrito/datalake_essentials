#------------------------------------------------------------------------------
# Variables - Globais
#------------------------------------------------------------------------------

variable "aws_region" {
  description = "Região da AWS onde os artefatos compartilhados serão publicados"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Nome global do projeto para padronização de nomenclatura e tags"
  type        = string
  default     = "datalake-essentials"
}

#------------------------------------------------------------------------------
# Variables - Biblioteca Compartilhada (Data Eng Utils)
#------------------------------------------------------------------------------

variable "s3_prefix" {
  description = "Pasta dentro do bucket support onde os arquivos da biblioteca serão salvos"
  type        = string
  default     = "shared-libs/data-eng-utils"
}

variable "lambda_compatible_runtimes" {
  description = "Versões de Python aceitas pela Lambda Layer (zoneinfo exige Python 3.9+)"
  type        = list(string)
  default     = ["python3.9", "python3.10", "python3.11", "python3.12"]
}

variable "lambda_compatible_architectures" {
  description = "Arquiteturas de processador suportadas pela Lambda Layer"
  type        = list(string)
  default     = ["x86_64", "arm64"]
}