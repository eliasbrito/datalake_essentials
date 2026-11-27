#------------------------------------------------------------------------------
# Variables - Globais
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

#------------------------------------------------------------------------------
# Variables - Interruptores de Integração (Desacoplamento e FinOps)
#------------------------------------------------------------------------------

variable "enable_api_connectors_permissions" {
  description = "Se true, lê automaticamente no Mural Central os crachás das camadas 304 e 305 e libera acesso ao bucket Raw"
  type        = bool
  default     = true
}

variable "enable_quicksight_permissions" {
  description = "Se true, lê o crachá da camada 501-quicksight e libera acesso somente leitura na camada Curated (ative somente após subir a 501)"
  type        = bool
  default     = false
}

#------------------------------------------------------------------------------
# Variables - Tabelas Específicas e Opcionais
#------------------------------------------------------------------------------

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
  description = "Lista opcional de ARNs de crachás IAM extras adicionais com acesso ao bucket Raw"
  type        = list(string)
  default     = []
}