################################################################################
# DATABASE MIGRATION SERVICE (DMS)
################################################################################

# 1. SOURCE ENDPOINT 
resource "aws_dms_endpoint" "source_dms_endpoint" {
  database_name               = var.source_dms_endpoint_database_name
  endpoint_id                 = "${var.project_name}-${var.source_dms_endpoint_name}-${terraform.workspace}"
  endpoint_type               = var.source_dms_endpoint_type
  engine_name                 = var.source_dms_endpoint_engine_name
  extra_connection_attributes = var.source_dms_endpoint_extra_connection_attributes != "" ? var.source_dms_endpoint_extra_connection_attributes : null
  kms_key_arn                 = var.source_dms_endpoint_kms_key_arn != null && var.source_dms_endpoint_kms_key_arn != "" ? var.source_dms_endpoint_kms_key_arn : null
  password                    = var.source_dms_endpoint_password
  port                        = var.source_dms_endpoint_port
  server_name                 = var.source_dms_endpoint_server_name
  ssl_mode                    = var.source_dms_endpoint_ssl_mode != null && var.source_dms_endpoint_ssl_mode != "" ? var.source_dms_endpoint_ssl_mode : "none"
  username                    = var.source_dms_endpoint_username
}

# 2. TARGET ENDPOINT
resource "aws_dms_endpoint" "target_dms_endpoint" {
  database_name               = var.target_dms_endpoint_database_name
  endpoint_id                 = "${var.project_name}-${var.target_dms_endpoint_name}-${terraform.workspace}"
  endpoint_type               = var.target_dms_endpoint_type
  engine_name                 = var.target_dms_endpoint_engine_name
  extra_connection_attributes = var.target_dms_endpoint_extra_connection_attributes != "" ? var.target_dms_endpoint_extra_connection_attributes : null
  kms_key_arn                 = var.target_dms_endpoint_kms_key_arn != null && var.target_dms_endpoint_kms_key_arn != "" ? var.target_dms_endpoint_kms_key_arn : null
  password                    = var.target_dms_endpoint_password
  port                        = var.target_dms_endpoint_port
  server_name                 = var.target_dms_endpoint_server_name
  ssl_mode                    = var.target_dms_endpoint_ssl_mode != null && var.target_dms_endpoint_ssl_mode != "" ? var.target_dms_endpoint_ssl_mode : "none"
  username                    = var.target_dms_endpoint_username
}

# 3. REPLICATION SUBNET GROUP 
resource "aws_dms_replication_subnet_group" "dms_replication_subnet_group" {
  replication_subnet_group_description = var.dms_replication_subnet_group_description
  replication_subnet_group_id          = "${var.project_name}-${var.dms_replication_subnet_group_name}-${terraform.workspace}"

  subnet_ids = [
    var.dms_replication_subnet_id_0,
    var.dms_replication_subnet_id_1
  ]

  tags = {
    Name = "${var.project_name}-${var.dms_replication_subnet_group_name}-${terraform.workspace}"
  }
}

# 4. REPLICATION INSTANCE 
resource "aws_dms_replication_instance" "dms_replication_instance" {
  allocated_storage           = var.dms_replication_instance_allocated_storage
  apply_immediately           = var.dms_replication_instance_apply_immediately
  auto_minor_version_upgrade  = var.dms_replication_instance_auto_minor_version_upgrade
  availability_zone           = var.dms_replication_instance_multi_az ? null : (var.dms_replication_instance_availability_zone != "" ? var.dms_replication_instance_availability_zone : null)
  engine_version              = var.dms_replication_instance_engine_version != null && var.dms_replication_instance_engine_version != "" ? var.dms_replication_instance_engine_version : null
  kms_key_arn                 = var.dms_replication_instance_kms_key_arn != null && var.dms_replication_instance_kms_key_arn != "" ? var.dms_replication_instance_kms_key_arn : null
  multi_az                    = var.dms_replication_instance_multi_az
  publicly_accessible         = var.dms_replication_instance_publicly_accessible
  replication_instance_class  = var.dms_replication_instance_class
  replication_instance_id     = "${var.project_name}-${var.dms_replication_instance_name}-${terraform.workspace}"
  replication_subnet_group_id = aws_dms_replication_subnet_group.dms_replication_subnet_group.id
  vpc_security_group_ids      = var.dms_replication_instance_vpc_security_group_ids

  tags = {
    Name = "${var.project_name}-${var.dms_replication_instance_name}-${terraform.workspace}"
  }
}

# 5. REPLICATION TASK 
resource "aws_dms_replication_task" "dms_replication_task" {
  migration_type            = var.dms_replication_task_migration_type
  replication_task_id       = "${var.project_name}-${var.dms_replication_task_name}-${terraform.workspace}"
  replication_task_settings = var.dms_replication_task_settings != null && var.dms_replication_task_settings != "" ? var.dms_replication_task_settings : null
  table_mappings            = var.dms_replication_task_table_mappings
  source_endpoint_arn       = aws_dms_endpoint.source_dms_endpoint.endpoint_arn
  replication_instance_arn  = aws_dms_replication_instance.dms_replication_instance.replication_instance_arn
  target_endpoint_arn       = aws_dms_endpoint.target_dms_endpoint.endpoint_arn

  tags = {
    Name = "${var.project_name}-${var.dms_replication_task_name}-${terraform.workspace}"
  }
}