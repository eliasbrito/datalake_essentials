#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------

variable "project_name" {
  description = "Nome global do projeto para padronização de nomenclatura"
  type        = string
  default     = "datalake-essentials"
}

variable "kms_key_arn" {
  description = "ARN da Chave KMS da Fundação para encriptar a tabela (se null, usa a chave padrão da AWS)"
  type        = string
  default     = null
}

variable "dynamodb_table_name" {
  description = "Nome base da tabela no DynamoDB"
  type        = string
  default     = "dynamodb_table"
}

variable "dynamodb_table_billing_mode" {
  description = "Modo de cobrança da tabela (PAY_PER_REQUEST cobra só pelo uso; PROVISIONED cobra capacidade fixa)"
  type        = string
  default     = "PAY_PER_REQUEST"
}

variable "dynamodb_table_hash_key" {
  description = "Nome do campo que será a chave principal (Partition Key) da tabela"
  type        = string
  default     = "hash_key"
}

variable "dynamodb_table_hash_key_attribute_type" {
  description = "Tipo de dado da chave principal: S (Texto), N (Número) ou B (Binário)"
  type        = string
  default     = "S"
}

variable "dynamodb_table_range_key" {
  description = "Nome do campo opcional que será a chave secundária de ordenação (Sort Key). Use null para desativar"
  type        = string
  default     = "table_name"
}

variable "dynamodb_table_range_key_attribute_type" {
  description = "Tipo de dado da chave secundária: S (Texto), N (Número) ou B (Binário)"
  type        = string
  default     = "S"
}