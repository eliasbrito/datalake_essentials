#------------------------------------------------------------------------------
# Variables - Global
#------------------------------------------------------------------------------
variable "aws_region" {
  description = "A região da AWS."
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "O nome global do projeto para tagueamento."
  type        = string
  default     = "DataLake Essentials"
}

#------------------------------------------------------------------------------
# Variables - Controle de Infraestrutura Híbrida
#------------------------------------------------------------------------------
variable "create_vpc" {
  description = "Se true, cria uma nova VPC Multi-AZ. Se false, usa a infra do cliente."
  type        = bool
  default     = true
}

# Variáveis para quando create_vpc = true
variable "vpc_cidr" {
  description = "O range de IPs (CIDR) da nova VPC."
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnets_cidr" {
  description = "Lista com os CIDRs das subnets públicas."
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnets_cidr" {
  description = "Lista com os CIDRs das subnets privadas."
  type        = list(string)
  default     = ["10.0.11.0/24", "10.0.12.0/24"]
}

# Variáveis para quando create_vpc = false (Rede do Cliente)
variable "existing_vpc_id" {
  description = "O ID da VPC já existente do cliente (BYOVPC)."
  type        = string
  default     = ""
}

variable "existing_private_subnet_ids" {
  description = "Lista de subnets privadas existentes do cliente (Recomendado 2 para Multi-AZ)."
  type        = list(string)
  default     = []
}