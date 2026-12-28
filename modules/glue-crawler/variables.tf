#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------

variable "project_name" {
  description = "Nome do projeto para padronização de nomenclatura"
  type        = string
  default     = "datalake-essentials"
}

variable "bucket_name" {
  description = "Nome do bucket S3 que o Crawler vai vasculhar"
  type        = string
}

variable "crawler_database_name" {
  description = "Nome base do banco de dados (estante) no Glue Data Catalog"
  type        = string
}

variable "crawler_name" {
  description = "Nome base do AWS Glue Crawler"
  type        = string
}

variable "crawler_role" {
  description = "ARN (endereço único) do crachá IAM com permissão para o Crawler rodar"
  type        = string
}

variable "crawler_table_prefix" {
  description = "Prefixo opcional adicionado na frente do nome de cada tabela descoberta"
  type        = string
  default     = ""
}

variable "crawler_targets" {
  description = "Lista de pastas dentro do bucket S3 que o Crawler deve rastrear (use [\"\"] para o bucket inteiro)"
  type        = list(string)
  default     = [""]
}

variable "schedule" {
  description = "Expressão cron opcional para rodar o Crawler automaticamente (ex: cron(0 12 * * ? *)). Se null, roda apenas sob demanda"
  type        = string
  default     = null
}

variable "security_configuration_name" {
  description = "Nome da configuração de segurança (KMS) associada ao Glue Crawler (opcional)"
  type        = string
  default     = null
}