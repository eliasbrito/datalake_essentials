#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------
variable "aws_region" {
  description = "A região da AWS"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "O nome global do projeto para tagueamento"
  type        = string
  default     = "datalake-essentials"
}

variable "dynamodb_table_name" {
  description = "Nome da tabela de aprovações no dynamodb"
  type        = string
  default     = "datalake-approvals"
}

variable "dynamodb_table_hash_key" {
  description = "Chave primária (identificador único) de cada registro na tabela"
  type        = string
  default     = "id"
}