#------------------------------------------------------------------------------
# Variables globais
#------------------------------------------------------------------------------
variable "project_name" {
  description = "Nome do projeto para padronização de nomenclatura"
  type        = string
  default     = "DataLake Essentials"
}

variable "aws_region" {
  description = "Região da AWS para deploy do bucket"
  type        = string
}

variable "account_id" {
  description = "ID da conta AWS (usado para compor o nome único do bucket)"
  type        = string
}

variable "kms_key_arn" {
  description = "ARN da Chave KMS da Fundação (Se nulo, usa a encriptação AES256 padrão do S3)"
  type        = string
  default     = null
}

#------------------------------------------------------------------------------
# Configurações do Bucket
#------------------------------------------------------------------------------
variable "bucket_prefix" {
  description = "Nome/Prefixo funcional do bucket (ex: raw, trusted, refined)"
  type        = string
}

variable "enable_versioning" {
  description = "Habilita o versionamento de objetos (Enabled / Suspended)"
  type        = string
  default     = "Enabled"
}

variable "enable_logging" {
  description = "ID do bucket destino para salvar os logs de acesso. Deixe vazio para desativar."
  type        = string
  default     = ""
}

variable "bucket_acl" {
  description = "Define a ACL do bucket. Se null, o controle de acesso por ACL é desativado (Recomendação AWS)."
  type        = string
  default     = null
}

variable "bucket_policy" {
  description = "Documento JSON com a política de acesso (Bucket Policy)"
  type        = string
  default     = ""
}