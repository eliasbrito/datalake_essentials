#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------

variable "project_name" {
  description = "Nome global do projeto para padronização de nomenclatura"
  type        = string
  default     = "datalake-essentials"
}

variable "kms_key_arn" {
  description = "ARN opcional da chave KMS para o Lake Formation criptografar e ler dados nos buckets"
  type        = string
  default     = null
}

variable "buckets_to_register" {
  description = "Mapa de buckets S3 que serão registrados no Lake Formation (ex: { raw = 'arn:aws:s3:::...' })"
  type        = map(string)
  default     = {}
}

variable "data_location_permissions" {
  description = "Mapa de permissões de acesso físico aos buckets registrados (DATA_LOCATION_ACCESS)"
  type = map(object({
    principal  = string
    bucket_key = string
  }))
  default = {}
}

variable "database_permissions" {
  description = "Mapa de permissões em estantes (Databases) do Glue Data Catalog"
  type = map(object({
    principal     = string
    database_name = string
    permissions   = list(string)
  }))
  default = {}
}

variable "table_wildcard_permissions" {
  description = "Mapa de permissões válidas para TODAS as tabelas (wildcard) dentro de um Database"
  type = map(object({
    principal     = string
    database_name = string
    permissions   = list(string)
  }))
  default = {}
}

variable "specific_table_permissions" {
  description = "Mapa de permissões para tabelas específicas pelo nome exato"
  type = map(object({
    principal     = string
    database_name = string
    table_name    = string
    permissions   = list(string)
  }))
  default = {}
}