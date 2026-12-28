#------------------------------------------------------------------------------
# Variables globais
#------------------------------------------------------------------------------
variable "project_name" {
  description = "Nome do projeto para padronização de nomenclatura (use letras minúsculas e hífen)"
  type        = string
  default     = "datalake-essentials"
}

variable "aws_region" {
  description = "Região da AWS onde o bucket será criado"
  type        = string
}

variable "account_id" {
  description = "ID da conta AWS (usado para garantir que o nome do bucket seja único no mundo)"
  type        = string
}

variable "kms_key_arn" {
  description = "ARN da Chave KMS da Fundação (se nulo, usa a criptografia AES256 padrão do S3)"
  type        = string
  default     = null
}

#------------------------------------------------------------------------------
# Configurações do Bucket
#------------------------------------------------------------------------------
variable "bucket_prefix" {
  description = "Prefixo funcional do bucket (ex: raw, cleaned, curated, support)"
  type        = string
}

variable "enable_versioning" {
  description = "Habilita o versionamento de arquivos (Enabled ou Suspended)"
  type        = string
  default     = "Enabled"
}

variable "enable_logging" {
  description = "Nome do bucket de destino para salvar os logs de acesso (deixe vazio para desativar)"
  type        = string
  default     = ""
}

variable "bucket_acl" {
  description = "Define a ACL do bucket (se null, desativa ACL seguindo a recomendação da AWS)"
  type        = string
  default     = null
}

variable "bucket_policy" {
  description = "Documento JSON opcional com política de acesso personalizada (Bucket Policy)"
  type        = string
  default     = null
}

variable "events_eventbridge" {
  description = "Se true, envia notificações para o Amazon EventBridge quando arquivos chegarem ao bucket"
  type        = bool
  default     = false
}