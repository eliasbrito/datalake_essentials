#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------

variable "secrets_name" {
    type        = string
    description = "Nome do secret"
}

variable "kms_key_id" {
    type        = string
    description = "ARN da Chave KMS da fundação para encriptar o cofre"
    default     = null 
}