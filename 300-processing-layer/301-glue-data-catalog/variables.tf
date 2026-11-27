################################################################################
# VARIÁVEIS GLOBAIS
################################################################################

variable "aws_region" {
  description = "A região da AWS onde o catálogo de dados e os crawlers serão criados"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "O nome global do projeto para padronização de nomenclatura e tags"
  type        = string
  default     = "datalake-essentials"
}

################################################################################
# CATÁLOGOS DE DADOS (GLUE DATABASES)
################################################################################

variable "cleaned_crawler_database_name" {
  description = "Nome base do catálogo (database) da camada Cleaned (receberá _<ambiente> automaticamente)"
  type        = string
  default     = "cleaned"
}

variable "curated_crawler_database_name" {
  description = "Nome base do catálogo (database) da camada Curated (receberá _<ambiente> automaticamente)"
  type        = string
  default     = "curated"
}

################################################################################
# ROBÔS BIBLIOTECÁRIOS (GLUE CRAWLERS)
################################################################################

variable "cleaned_crawler_name" {
  description = "Nome base do Glue Crawler responsável por catalogar o bucket Cleaned"
  type        = string
  default     = "cleaned"
}

variable "curated_crawler_name" {
  description = "Nome base do Glue Crawler responsável por catalogar o bucket Curated"
  type        = string
  default     = "curated"
}

################################################################################
# PREFIXO DAS TABELAS CATALOGADAS
################################################################################

variable "cleaned_crawler_table_prefix" {
  description = "Prefixo opcional adicionado ao nome das tabelas descobertas na camada Cleaned"
  type        = string
  default     = ""
}

variable "curated_crawler_table_prefix" {
  description = "Prefixo opcional adicionado ao nome das tabelas descobertas na camada Curated"
  type        = string
  default     = ""
}