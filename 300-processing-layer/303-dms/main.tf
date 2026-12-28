################################################################################
# DATA INPUT CONFIGURATION (Só consulta o Mural Central se create_dms = true)
################################################################################

data "aws_ssm_parameter" "kms_key_arn" {
  count = var.create_dms ? 1 : 0
  name  = "/${terraform.workspace}/foundation/kms/arn"
}

data "aws_ssm_parameter" "vpc_id" {
  count = var.create_dms ? 1 : 0
  name  = "/${terraform.workspace}/network/vpc/id"
}

data "aws_ssm_parameter" "subnet_private_0" {
  count = var.create_dms ? 1 : 0
  name  = "/${terraform.workspace}/network/subnets/private/0"
}

data "aws_ssm_parameter" "subnet_private_1" {
  count = var.create_dms ? 1 : 0
  name  = "/${terraform.workspace}/network/subnets/private/1"
}

################################################################################
# SECURITY GROUP (Grupo de Segurança Exclusivo do DMS na Rede Privada)
################################################################################

resource "aws_security_group" "dms_sg" {
  count       = var.create_dms ? 1 : 0
  name        = "${var.project_name}-dms-replication-sg-${terraform.workspace}"
  description = "Security Group exclusivo e independente para o DMS"
  vpc_id      = data.aws_ssm_parameter.vpc_id[0].value

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

################################################################################
# DATABASE MIGRATION SERVICE (Criado somente se create_dms = true)
################################################################################

module "database_migration_service" {
  count  = var.create_dms ? 1 : 0
  source = "../../modules/dms"

  # IDENTIFICAÇÃO GLOBAL DO PROJETO (Novo ajuste)
  project_name = var.project_name

  # SOURCE ENDPOINT 
  source_dms_endpoint_database_name               = var.source_dms_endpoint_database_name
  source_dms_endpoint_name                        = var.source_dms_endpoint_name
  source_dms_endpoint_type                        = var.source_dms_endpoint_type
  source_dms_endpoint_engine_name                 = var.source_dms_endpoint_engine_name
  source_dms_endpoint_extra_connection_attributes = var.source_dms_endpoint_extra_connection_attributes
  source_dms_endpoint_kms_key_arn                 = data.aws_ssm_parameter.kms_key_arn[0].value
  source_dms_endpoint_password                    = var.source_dms_endpoint_password
  source_dms_endpoint_port                        = var.source_dms_endpoint_port
  source_dms_endpoint_server_name                 = var.source_dms_endpoint_server_name
  source_dms_endpoint_ssl_mode                    = var.source_dms_endpoint_ssl_mode
  source_dms_endpoint_username                    = var.source_dms_endpoint_username

  # TARGET ENDPOINT 
  target_dms_endpoint_database_name               = var.target_dms_endpoint_database_name
  target_dms_endpoint_name                        = var.target_dms_endpoint_name
  target_dms_endpoint_type                        = var.target_dms_endpoint_type
  target_dms_endpoint_engine_name                 = var.target_dms_endpoint_engine_name
  target_dms_endpoint_extra_connection_attributes = var.target_dms_endpoint_extra_connection_attributes
  target_dms_endpoint_kms_key_arn                 = data.aws_ssm_parameter.kms_key_arn[0].value
  target_dms_endpoint_password                    = var.target_dms_endpoint_password
  target_dms_endpoint_port                        = var.target_dms_endpoint_port
  target_dms_endpoint_server_name                 = var.target_dms_endpoint_server_name
  target_dms_endpoint_ssl_mode                    = var.target_dms_endpoint_ssl_mode
  target_dms_endpoint_username                    = var.target_dms_endpoint_username

  # REPLICATION SUBNET GROUP 
  dms_replication_subnet_group_description = var.dms_replication_subnet_group_description
  dms_replication_subnet_group_name        = var.dms_replication_subnet_group_name
  dms_replication_subnet_id_0              = data.aws_ssm_parameter.subnet_private_0[0].value
  dms_replication_subnet_id_1              = data.aws_ssm_parameter.subnet_private_1[0].value

  # REPLICATION INSTANCE 
  dms_replication_instance_allocated_storage          = var.dms_replication_instance_allocated_storage
  dms_replication_instance_apply_immediately          = var.dms_replication_instance_apply_immediately
  dms_replication_instance_auto_minor_version_upgrade = var.dms_replication_instance_auto_minor_version_upgrade
  dms_replication_instance_availability_zone          = var.dms_replication_instance_availability_zone
  dms_replication_instance_engine_version             = var.dms_replication_instance_engine_version
  dms_replication_instance_kms_key_arn                = data.aws_ssm_parameter.kms_key_arn[0].value
  dms_replication_instance_multi_az                   = var.dms_replication_instance_multi_az
  dms_replication_instance_publicly_accessible        = var.dms_replication_instance_publicly_accessible
  dms_replication_instance_class                      = var.dms_replication_instance_class
  dms_replication_instance_name                       = var.dms_replication_instance_name
  dms_replication_instance_vpc_security_group_ids     = [aws_security_group.dms_sg[0].id]

  # REPLICATION TASK 
  dms_replication_task_migration_type = var.dms_replication_task_migration_type
  dms_replication_task_name           = var.dms_replication_task_name
  dms_replication_task_settings       = var.dms_replication_task_settings
  dms_replication_task_table_mappings = var.dms_replication_task_table_mappings
}