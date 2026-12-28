#------------------------------------------------------------------------------
# Variables Globais do Módulo
#------------------------------------------------------------------------------
variable "project_name" {
  description = "Nome global do projeto para padronização de nomenclatura"
  type        = string
  default     = "datalake-essentials"
}

#########################################
#####      SOURCE ENDPOINT         ######
#########################################
variable "source_dms_endpoint_database_name" {
  description = "Nome do banco de dados de origem"
  type        = string
  default     = "source-database"
}

variable "source_dms_endpoint_name" {
  description = "Nome base do endpoint de origem"
  type        = string
  default     = "source-dms-endpoint"
}

variable "source_dms_endpoint_type" {
  description = "Tipo do endpoint (sempre 'source' para origem)"
  type        = string
  default     = "source"
}

variable "source_dms_endpoint_engine_name" {
  description = "Motor do banco de origem (ex: aurora, postgres, mysql, sqlserver)"
  type        = string
  default     = "aurora"
}

variable "source_dms_endpoint_extra_connection_attributes" {
  description = "Atributos extras opcionais de conexão na origem"
  type        = string
  default     = ""
}

variable "source_dms_endpoint_kms_key_arn" {
  description = "ARN da chave KMS para criptografar a conexão de origem (opcional)"
  type        = string
  default     = null
}

variable "source_dms_endpoint_password" {
  description = "Senha de login do banco de origem (protegida nos logs)"
  type        = string
  sensitive   = true
  default     = null
}

variable "source_dms_endpoint_port" {
  description = "Porta de rede do banco de origem (ex: 3306 para MySQL/Aurora, 5432 para Postgres)"
  type        = number
  default     = null
}

variable "source_dms_endpoint_server_name" {
  description = "Endereço (host) do servidor do banco de origem"
  type        = string
  default     = ""
}

variable "source_dms_endpoint_ssl_mode" {
  description = "Modo SSL da conexão de origem (none, require, verify-ca ou verify-full)"
  type        = string
  default     = "none"
}

variable "source_dms_endpoint_username" {
  description = "Usuário de login do banco de origem"
  type        = string
  default     = ""
}

#########################################
#####      TARGET ENDPOINT         ######
#########################################
variable "target_dms_endpoint_database_name" {
  description = "Nome do banco de dados de destino"
  type        = string
  default     = "target-database"
}

variable "target_dms_endpoint_name" {
  description = "Nome base do endpoint de destino"
  type        = string
  default     = "target-dms-endpoint"
}

variable "target_dms_endpoint_type" {
  description = "Tipo do endpoint (sempre 'target' para destino)"
  type        = string
  default     = "target"
}

variable "target_dms_endpoint_engine_name" {
  description = "Motor do destino (ex: aurora, postgres, s3)"
  type        = string
  default     = "aurora"
}

variable "target_dms_endpoint_extra_connection_attributes" {
  description = "Atributos extras opcionais de conexão no destino"
  type        = string
  default     = ""
}

variable "target_dms_endpoint_kms_key_arn" {
  description = "ARN da chave KMS para criptografar a conexão de destino (opcional)"
  type        = string
  default     = null
}

variable "target_dms_endpoint_password" {
  description = "Senha de login do banco de destino (protegida nos logs)"
  type        = string
  sensitive   = true
  default     = null
}

variable "target_dms_endpoint_port" {
  description = "Porta de rede do banco de destino"
  type        = number
  default     = null
}

variable "target_dms_endpoint_server_name" {
  description = "Endereço (host) do servidor do banco de destino"
  type        = string
  default     = ""
}

variable "target_dms_endpoint_ssl_mode" {
  description = "Modo SSL da conexão de destino (none, require, verify-ca ou verify-full)"
  type        = string
  default     = "none"
}

variable "target_dms_endpoint_username" {
  description = "Usuário de login do banco de destino"
  type        = string
  default     = ""
}

#########################################
####   REPLICATION SUBNET GROUP    ######
#########################################
variable "dms_replication_subnet_group_description" {
  description = "Descrição do grupo de subnets privadas do DMS"
  type        = string
  default     = "Subnet group privado para replicação do DMS"
}

variable "dms_replication_subnet_group_name" {
  description = "Nome base do grupo de subnets do DMS"
  type        = string
  default     = "dms-replication-subnet-group"
}

variable "dms_replication_subnet_id_0" {
  description = "ID da primeira subnet privada (AZ A)"
  type        = string
  default     = ""
}

variable "dms_replication_subnet_id_1" {
  description = "ID da segunda subnet privada (AZ B)"
  type        = string
  default     = ""
}

#########################################
#####   REPLICATION INSTANCE       ######
#########################################
variable "dms_replication_instance_allocated_storage" {
  description = "Espaço de disco em GB alocado para o caminhão do DMS"
  type        = number
  default     = 50
}

variable "dms_replication_instance_apply_immediately" {
  description = "Se true, aplica mudanças imediatamente; se false, aguarda a janela de manutenção"
  type        = bool
  default     = false
}

variable "dms_replication_instance_auto_minor_version_upgrade" {
  description = "Se true, aplica atualizações pequenas de segurança automaticamente"
  type        = bool
  default     = true
}

variable "dms_replication_instance_availability_zone" {
  description = "Zona de disponibilidade (AZ) opcional. Se null, a AWS escolhe automaticamente"
  type        = string
  default     = null
}

variable "dms_replication_instance_engine_version" {
  description = "Versão do motor DMS. Se null, a AWS usa automaticamente a versão estável atual"
  type        = string
  default     = null
}

variable "dms_replication_instance_kms_key_arn" {
  description = "ARN da chave KMS para criptografar o disco do caminhão DMS (opcional)"
  type        = string
  default     = null
}

variable "dms_replication_instance_multi_az" {
  description = "Se true, cria uma cópia reserva em outro prédio físico (alta disponibilidade)"
  type        = bool
  default     = false
}

variable "dms_replication_instance_publicly_accessible" {
  description = "Se false (recomendado), mantém o DMS isolado na rede privada sem IP público"
  type        = bool
  default     = false
}

variable "dms_replication_instance_class" {
  description = "Porte da máquina de replicação (ex: dms.t3.micro para testes)"
  type        = string
  default     = "dms.t3.micro"
}

variable "dms_replication_instance_name" {
  description = "Nome base da instância de replicação do DMS"
  type        = string
  default     = "dms-replication-instance"
}

variable "dms_replication_instance_vpc_security_group_ids" {
  description = "Lista de IDs de Security Groups (firewalls) aplicados à instância DMS"
  type        = list(string)
  default     = []
}

#########################################
######      REPLICATION TASK       ######
#########################################
variable "dms_replication_task_migration_type" {
  description = "Tipo da migração: full-load (tudo), cdc (só novidades) ou full-load-and-cdc (ambos)"
  type        = string
  default     = "full-load"
}

variable "dms_replication_task_name" {
  description = "Nome base da tarefa de replicação"
  type        = string
  default     = "dms-replication-task"
}

variable "dms_replication_task_settings" {
  description = "Configurações avançadas em JSON da tarefa (opcional)"
  type        = string
  default     = null
}

variable "dms_replication_task_table_mappings" {
  description = "Regra em JSON informando quais esquemas e tabelas copiar ('%' significa todos)"
  type        = string
  default     = "{\"rules\":[{\"rule-type\":\"selection\",\"rule-id\":\"1\",\"rule-name\":\"1\",\"object-locator\":{\"schema-name\":\"%\",\"table-name\":\"%\"},\"rule-action\":\"include\"}]}"
}