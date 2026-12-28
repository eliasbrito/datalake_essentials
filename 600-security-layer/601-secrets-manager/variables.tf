#------------------------------------------------------------------------------
# Variables - Globais
#------------------------------------------------------------------------------

variable "aws_region" {
  description = "Região da AWS onde os cofres de segredos serão criados"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Nome global do projeto para padronização de nomenclatura e tags"
  type        = string
  default     = "datalake-essentials"
}

#------------------------------------------------------------------------------
# Variables - Catálogo de Cofres (Secrets Manager)
#------------------------------------------------------------------------------

variable "recovery_window_in_days" {
  description = "Dias que cada cofre fica na lixeira ao ser excluído (0 para apagar na hora ou entre 7 e 30 dias)"
  type        = number
  default     = 30
}

variable "secrets" {
  description = "Dicionário de cofres a criar: chave = caminho do segredo, valor = descrição humana"
  type        = map(string)
  default = {
    "source/database" = "Credenciais do banco de dados de origem (DMS)"
    "api/default"     = "Credenciais e chave de acesso da API do Conector Padrão"
  }
}