#------------------------------------------------------------------------------
# Variables - Global
#------------------------------------------------------------------------------
variable "aws_region" {
  description = "Região da AWS onde o DMS será criado"
  type        = string
  default     = "us-east-1"
}

variable "project_name" {
  description = "Nome global do projeto para tagueamento e nomenclatura"
  type        = string
  default     = "datalake-essentials"
}

variable "create_dms" {
  description = "Interruptor FinOps: se true, cria a infraestrutura do DMS; se false, mantém desligado com custo zero"
  type        = bool
  default     = false
}

#########################################
#####     SOURCE ENDPOINT          ######
#########################################
variable "source_dms_endpoint_database_name" {
  description = "Nome do banco de dados de origem"
  type        = string
  default     = "source-database"
}

variable "source_dms_endpoint_name" {
  description = "Identificador do endpoint de origem no DMS"
  type        = string
  default     = "source-dms-endpoint"
}

variable "source_dms_endpoint_type" {
  description = "Tipo do endpoint (sempre 'source' para origem)"
  type        = string
  default     = "source"
}

variable "source_dms_endpoint_engine_name" {
  description = "Motor do banco de dados de origem (ex: aurora, postgres, mysql, sqlserver)"
  type        = string
  default     = "aurora"
}

variable "source_dms_endpoint_extra_connection_attributes" {
  description = "Atributos extras opcionais de conexão na origem"
  type        = string
  default     = ""
}

variable "source_dms_endpoint_password" {
  description = "Senha do banco de origem (informe via variável segura ou Secrets Manager em produção)"
  type        = string
  sensitive   = true
  default     = null
}

variable "source_dms_endpoint_port" {
  description = "Porta de rede usada pelo banco de dados de origem (ex: 3306 para MySQL/Aurora, 5432 para Postgres)"
  type        = number
  default     = 3306
}

variable "source_dms_endpoint_server_name" {
  description = "Endereço (host) do servidor do banco de origem"
  type        = string
  default     = "source-datalake-foundation-server"
}

variable "source_dms_endpoint_ssl_mode" {
  description = "Modo de criptografia SSL na conexão de origem (none, require, verify-ca, verify-full)"
  type        = string
  default     = "none"
}

variable "source_dms_endpoint_username" {
  description = "Usuário de login no banco de dados de origem"
  type        = string
  default     = "source-endpoint-username"
}

#########################################
#####     TARGET ENDPOINT          ######
#########################################
variable "target_dms_endpoint_database_name" {
  description = "Nome do banco de dados de destino"
  type        = string
  default     = "target-database"
}

variable "target_dms_endpoint_name" {
  description = "Identificador do endpoint de destino no DMS"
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

variable "target_dms_endpoint_password" {
  description = "Senha do banco de destino (informe via variável segura ou Secrets Manager em produção)"
  type        = string
  sensitive   = true
  default     = null
}

variable "target_dms_endpoint_port" {
  description = "Porta de rede usada pelo banco de dados de destino"
  type        = number
  default     = 3306
}

variable "target_dms_endpoint_server_name" {
  description = "Endereço (host) do servidor do banco de destino"
  type        = string
  default     = "target-datalake-foundation-server"
}

variable "target_dms_endpoint_ssl_mode" {
  description = "Modo de criptografia SSL na conexão de destino"
  type        = string
  default     = "none"
}

variable "target_dms_endpoint_username" {
  description = "Usuário de login no banco de dados de destino"
  type        = string
  default     = "target-endpoint-username"
}

#########################################
####   REPLICATION SUBNET GROUP    ######
#########################################
variable "dms_replication_subnet_group_description" {
  description = "Descrição do grupo de subnets privadas onde o DMS vai rodar"
  type        = string
  default     = "Subnet group privado para replicação do DMS"
}

variable "dms_replication_subnet_group_name" {
  description = "Nome do grupo de subnets do DMS"
  type        = string
  default     = "dms-replication-subnet-group"
}

#########################################
#####   REPLICATION INSTANCE       ######
#########################################
variable "dms_replication_instance_allocated_storage" {
  description = "Espaço de disco em GB reservado para o caminhão do DMS"
  type        = number
  default     = 50
}

variable "dms_replication_instance_apply_immediately" {
  description = "Se true, aplica mudanças imediatamente; se false, espera a janela de manutenção"
  type        = bool
  default     = false
}

variable "dms_replication_instance_auto_minor_version_upgrade" {
  description = "Se true, atualiza pequenas versões de segurança automaticamente"
  type        = bool
  default     = false
}

variable "dms_replication_instance_availability_zone" {
  description = "Prédio físico (AZ) opcional da instância. Se null, a AWS escolhe automaticamente"
  type        = string
  default     = null
}

variable "dms_replication_instance_engine_version" {
  description = "Versão do motor DMS. Se null, a AWS usa automaticamente a versão mais recente estável"
  type        = string
  default     = null
}

variable "dms_replication_instance_multi_az" {
  description = "Se true, cria uma cópia reserva do caminhão em outro prédio físico (alta disponibilidade)"
  type        = bool
  default     = false
}

variable "dms_replication_instance_publicly_accessible" {
  description = "Se false (recomendado), mantém o DMS escondido na rede privada sem IP público"
  type        = bool
  default     = false
}

variable "dms_replication_instance_class" {
  description = "Porte/potência da máquina de replicação (ex: dms.t3.micro para testes)"
  type        = string
  default     = "dms.t3.micro"
}

variable "dms_replication_instance_name" {
  description = "Nome base da instância de replicação do DMS"
  type        = string
  default     = "dms-replication-instance"
}

#########################################
######      REPLICATION TASK       ######
#########################################
variable "dms_replication_task_migration_type" {
  description = "Tipo da carga: full-load (tudo de uma vez), cdc (só novidades) ou full-load-and-cdc (ambos)"
  type        = string
  default     = "full-load"
}

variable "dms_replication_task_name" {
  description = "Nome identificador da tarefa de replicação"
  type        = string
  default     = "dms-replication-task"
}

variable "dms_replication_task_settings" {
  description = "Configurações avançadas em JSON da tarefa (opcional)"
  type        = string
  default     = null
}

variable "dms_replication_task_table_mappings" {
  description = "Regra em JSON dizendo quais esquemas e tabelas devem ser copiados ('%' significa tudo)"
  type        = string
  default     = "{\"rules\":[{\"rule-type\":\"selection\",\"rule-id\":\"1\",\"rule-name\":\"1\",\"object-locator\":{\"schema-name\":\"%\",\"table-name\":\"%\"},\"rule-action\":\"include\"}]}"
}