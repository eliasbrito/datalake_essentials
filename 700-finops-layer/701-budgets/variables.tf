#------------------------------------------------------------------------------
# Variables - Globais
#------------------------------------------------------------------------------

variable "aws_region" {
  description = "Região da AWS onde os recursos de FinOps serão configurados"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Nome global do projeto para padronização de nomenclatura e tags"
  type        = string
  default     = "datalake-essentials"
}

#------------------------------------------------------------------------------
# Variables - Limites Mensais (em USD) e E-mail de Alerta
#------------------------------------------------------------------------------

variable "global_limit" {
  description = "Limite mensal máximo (em USD) para todo o Data Lake"
  type        = string
  default     = "100"
}

variable "layer_200_limit" {
  description = "Limite mensal máximo (em USD) para a Camada de Armazenamento (200-storage-layer)"
  type        = string
  default     = "15"
}

variable "layer_300_limit" {
  description = "Limite mensal máximo (em USD) para a Camada de Processamento (300-processing-layer: Glue, Lambda, DMS)"
  type        = string
  default     = "30"
}

variable "layer_400_limit" {
  description = "Limite mensal máximo (em USD) para a Camada de Orquestração (400-orchestration-layer: Step Functions)"
  type        = string
  default     = "10"
}

variable "layer_500_limit" {
  description = "Limite mensal máximo (em USD) para a Camada de Visualização (500-visualization-layer: Athena, QuickSight)"
  type        = string
  default     = "25"
}

variable "layer_600_limit" {
  description = "Limite mensal máximo (em USD) para a Camada de Segurança (600-security-layer: Secrets Manager, Lake Formation)"
  type        = string
  default     = "20"
}

variable "cloudwatch_limit" {
  description = "Limite mensal máximo (em USD) para logs no Amazon CloudWatch"
  type        = string
  default     = "10"
}

variable "alert_email" {
  description = "Endereço de e-mail que receberá os avisos de limite de custos (informado no deploy para não expor no Git)"
  type        = string
}
