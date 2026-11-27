#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------

variable "secrets_name" {
  description = "Nome (caminho) único do cofre de segredos no AWS Secrets Manager"
  type        = string
}

variable "description" {
  description = "Descrição humana explicando quais senhas ou chaves ficam guardadas neste cofre"
  type        = string
  default     = "Cofre de segredos seguro do Data Lake"
}

variable "kms_key_id" {
  description = "ARN da Chave KMS da fundação para encriptar o cofre (se null, usa a chave padrão da AWS)"
  type        = string
  default     = null
}

variable "recovery_window_in_days" {
  description = "Dias que o cofre fica na lixeira antes de ser apagado de vez (0 para apagar na hora ou entre 7 e 30 dias)"
  type        = number
  default     = 30
}