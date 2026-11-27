#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------

variable "aws_region" {
  description = "Região da AWS onde o Lake Formation será configurado"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Nome global do projeto para padronização de nomenclatura e tags"
  type        = string
  default     = "datalake-essentials"
}

variable "cleaned_tables" {
  description = "Lista opcional de nomes de tabelas específicas na camada Cleaned"
  type        = list(string)
  default     = []
}

variable "query_tables" {
  description = "Lista opcional de nomes de tabelas específicas na camada Curated"
  type        = list(string)
  default     = []
}

variable "extra_raw_access_role_arns" {
  description = "Lista opcional de ARNs de crachás IAM extras (ex: Conectores de API 304/305) com acesso ao bucket Raw"
  type        = list(string)
  default     = []
}