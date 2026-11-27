#------------------------------------------------------------------------------
# Variables - Globais
#------------------------------------------------------------------------------

variable "aws_region" {
  description = "Região da AWS onde o QuickSight e o Athena serão criados"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Nome global do projeto para padronização de nomenclatura"
  type        = string
  default     = "datalake-essentials"
}

variable "account_id" {
  description = "ID numérico da conta AWS atual"
  type        = string
}

#------------------------------------------------------------------------------
# Variables - Athena
#------------------------------------------------------------------------------

variable "aws_data_catalog" {
  description = "Nome do catálogo de dados no Amazon Athena"
  type        = string
  default     = "AwsDataCatalog"
}

variable "athena_workgroup_name" {
  description = "Nome base do Workgroup do Amazon Athena"
  type        = string
  default     = "datalake-essentials"
}

variable "athena_output" {
  description = "Prefixo da pasta no bucket de suporte para salvar resultados do Athena"
  type        = string
  default     = "aws-athena-query-results"
}

#------------------------------------------------------------------------------
# Variables - QuickSight (Grupos, Usuários, Tabelas e Permissões)
#------------------------------------------------------------------------------

variable "group_prefix" {
  description = "Lista de nomes base dos grupos a serem criados no QuickSight"
  type        = list(string)
  default     = ["quicksight-author-group"]
}

variable "member_name" {
  description = "Lista de mapas contendo 'username' e 'group' dos colaboradores do QuickSight"
  type        = list(map(string))
  default     = []
}

variable "athena_table" {
  description = "Lista com os nomes das tabelas do Athena que virarão Datasets no QuickSight"
  type        = list(string)
  default     = []
}

variable "table_schema_dataset" {
  description = "Lista de esquemas (colunas e tipos) na mesma ordem de athena_table"
  type        = list(list(map(string)))
  default     = []
}

variable "permissions_datasource" {
  description = "Ações permitidas para o grupo principal na fonte de dados (Data Source)"
  type        = list(string)
  default = [
    "quicksight:DeleteDataSource",
    "quicksight:DescribeDataSource",
    "quicksight:DescribeDataSourcePermissions",
    "quicksight:PassDataSource",
    "quicksight:UpdateDataSource",
    "quicksight:UpdateDataSourcePermissions"
  ]
}

variable "permissions_dataset" {
  description = "Ações permitidas para o grupo principal nos conjuntos de dados (Datasets)"
  type        = list(string)
  default = [
    "quicksight:PassDataSet",
    "quicksight:DescribeIngestion",
    "quicksight:CreateIngestion",
    "quicksight:UpdateDataSet",
    "quicksight:DeleteDataSet",
    "quicksight:DescribeDataSet",
    "quicksight:CancelIngestion",
    "quicksight:DescribeDataSetPermissions",
    "quicksight:ListIngestions",
    "quicksight:UpdateDataSetPermissions"
  ]
}