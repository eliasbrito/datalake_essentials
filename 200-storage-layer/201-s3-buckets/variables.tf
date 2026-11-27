################################################################################
# VARIÁVEIS GLOBAIS
################################################################################

variable "aws_region" {
  description = "A região da AWS onde os buckets S3 serão criados"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "O nome global do projeto para padronização de tags"
  type        = string
  default     = "datalake-essentials"
}

################################################################################
# PREFIXOS DOS BUCKETS (ARQUITETURA MEDALHÃO + SUPORTE)
################################################################################

variable "raw_bucket_prefix" {
  description = "Prefixo do bucket raw (camada Bronze - dados brutos)"
  type        = string
  default     = "raw"
}

variable "cleaned_bucket_prefix" {
  description = "Prefixo do bucket cleaned (camada Silver - dados limpos)"
  type        = string
  default     = "cleaned"
}

variable "curated_bucket_prefix" {
  description = "Prefixo do bucket curated (camada Gold - dados prontos para negócio)"
  type        = string
  default     = "curated"
}

variable "support_bucket_prefix" {
  description = "Prefixo do bucket support (scripts, bibliotecas compartilhadas e logs temporários)"
  type        = string
  default     = "support"
}

################################################################################
# VERSIONAMENTO (Histórico de versões dos arquivos)
################################################################################

variable "raw_enable_versioning" {
  description = "Habilitar histórico de versões no bucket raw (Enabled ou Suspended)"
  type        = string
  default     = "Enabled"
}

variable "cleaned_enable_versioning" {
  description = "Habilitar histórico de versões no bucket cleaned (Enabled ou Suspended)"
  type        = string
  default     = "Enabled"
}

variable "curated_enable_versioning" {
  description = "Habilitar histórico de versões no bucket curated (Enabled ou Suspended)"
  type        = string
  default     = "Enabled"
}

variable "support_enable_versioning" {
  description = "Habilitar histórico de versões no bucket support (Enabled ou Suspended)"
  type        = string
  default     = "Enabled"
}

################################################################################
# LOGS DE AUDITORIA (Envio para o bucket infra_logs da camada 000)
################################################################################

variable "raw_enable_logging" {
  description = "Habilitar envio de logs de acesso do bucket raw para o bucket infra_logs"
  type        = string
  default     = "Enabled"
}

variable "cleaned_enable_logging" {
  description = "Habilitar envio de logs de acesso do bucket cleaned para o bucket infra_logs"
  type        = string
  default     = "Enabled"
}

variable "curated_enable_logging" {
  description = "Habilitar envio de logs de acesso do bucket curated para o bucket infra_logs"
  type        = string
  default     = "Enabled"
}

variable "support_enable_logging" {
  description = "Habilitar envio de logs de acesso do bucket support para o bucket infra_logs"
  type        = string
  default     = "Enabled"
}

################################################################################
# ACL (Recomendação oficial AWS: manter null para desabilitar ACLs)
################################################################################

variable "raw_bucket_acl" {
  description = "ACL opcional do bucket raw (manter null para seguir o padrão moderno da AWS sem ACLs)"
  type        = string
  default     = null
}

variable "cleaned_bucket_acl" {
  description = "ACL opcional do bucket cleaned (manter null para seguir o padrão moderno da AWS sem ACLs)"
  type        = string
  default     = null
}

variable "curated_bucket_acl" {
  description = "ACL opcional do bucket curated (manter null para seguir o padrão moderno da AWS sem ACLs)"
  type        = string
  default     = null
}

variable "support_bucket_acl" {
  description = "ACL opcional do bucket support (manter null para seguir o padrão moderno da AWS sem ACLs)"
  type        = string
  default     = null
}