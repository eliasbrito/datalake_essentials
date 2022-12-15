#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------
#ENDPOINT
variable dms_endpoint_database_name {}
variable dms_endpoint_name {}
variable dms_endpoint_type {}
variable dms_endpoint_engine_name {}
variable dms_endpoint_extra_connection_attributes {}
variable dms_endpoint_kms_key_arn {}
variable dms_endpoint_password {}
variable dms_endpoint_port {}
variable dms_endpoint_server_name {}
variable dms_endpoint_ssl_mode {}


# REPLICATION SUBNET GROUP
variable dms_replication_subnet_group_description {}
variable dms_replication_subnet_group_name {}
variable dms_replication_subnet_group_ids {}


# REPLICATION INSTANCE
variable dms_replication_instance_allocated_storage {}
variable dms_replication_instance_apply_immediately {}
variable dms_replication_instance_auto_minor_version_upgrade {}
variable dms_replication_instance_availability_zone {}
variable dms_replication_instance_engine_version {}
variable dms_replication_instance_kms_key_arn {}
variable dms_replication_instance_multi_az {}
variable dms_replication_instance_publicly_accessible {}
variable dms_replication_instance_class {}
variable dms_replication_instance_name {}
# variable dms_replication_instance_vpc_security_group_ids {}

# REPLICATION TASK
variable dms_replication_task_migration_type {}
variable dms_replication_task_name {}
variable dms_replication_task_settings {}
variable dms_replication_task_source_endpoint_arn {}
variable dms_replication_task_table_mappings {}
variable dms_replication_task_target_endpoint_arn {}