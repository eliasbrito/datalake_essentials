# ######################################################################################################################
# # DATABASE MIGRATION SERVICE (DMS)
# ######################################################################################################################
# ENDPOINT
resource "aws_dms_endpoint" "dms_endpoint" {
  database_name               = "${var.dms_endpoint_database_name}"
  endpoint_id                 = "${var.dms_endpoint_name}"
  endpoint_type               = "${var.dms_endpoint_type}"
  engine_name                 = "${var.dms_endpoint_engine_name}"
  extra_connection_attributes = "${var.dms_endpoint_extra_connection_attributes}"
  kms_key_arn                 = "${var.dms_endpoint_kms_key_arn}"
  password                    = "${var.dms_endpoint_password}"
  port                        = "${var.dms_endpoint_port}"
  server_name                 = "${var.dms_endpoint_server_name}"
  ssl_mode                    = "${var.dms_endpoint_ssl_mode}"

}

# REPLICATION SUBNET GROUP
resource "aws_dms_replication_subnet_group" "dms_replication_subnet_group" {
  replication_subnet_group_description = "${var.dms_replication_subnet_group_description}"
  replication_subnet_group_id          = "${var.dms_replication_subnet_group_name}"

  subnet_ids = [
    "${var.dms_replication_subnet_group_ids}"
  ]

  tags = {
    Name = "${var.dms_replication_subnet_group_name}"
  }
}

# REPLICATION INSTANCE
resource "aws_dms_replication_instance" "dms_replication_instance" {
  allocated_storage            = "${var.dms_replication_instance_allocated_storage}"
  apply_immediately            = "${var.dms_replication_instance_apply_immediately}"
  auto_minor_version_upgrade   = "${var.dms_replication_instance_auto_minor_version_upgrade}"
  availability_zone            = "${var.dms_replication_instance_availability_zone}"
  engine_version               = "${var.dms_replication_instance_engine_version}"
  kms_key_arn                  = "${var.dms_replication_instance_kms_key_arn}"
  multi_az                     = "${var.dms_replication_instance_multi_az}"
  publicly_accessible          = "${var.dms_replication_instance_publicly_accessible}"
  replication_instance_class   = "${var.dms_replication_instance_class}"
  replication_instance_id      = "${var.dms_replication_instance_name}"
  replication_subnet_group_id  = aws_dms_replication_subnet_group.dms_replication_subnet_group.id

  tags = {
    Name = "${var.dms_replication_instance_name}"
  }

  # vpc_security_group_ids = [
  #   "${var.dms_replication_instance_vpc_security_group_ids}"
  # ]

}

# REPLICATION TASK
resource "aws_dms_replication_task" "dms_replication_task" {
  migration_type            = "${var.dms_replication_task_migration_type}"
  replication_instance_arn  = aws_dms_replication_instance.dms_replication_instance.replication_instance_arn
  replication_task_id       = "${var.dms_replication_task_name}"
  replication_task_settings = "${var.dms_replication_task_settings}"
  source_endpoint_arn       = "${var.dms_replication_task_source_endpoint_arn}"
  table_mappings            = "${var.dms_replication_task_table_mappings}"

  tags = {
    Name = "${var.dms_replication_task_name}"
  }

  target_endpoint_arn = "${var.dms_replication_task_target_endpoint_arn}"
}