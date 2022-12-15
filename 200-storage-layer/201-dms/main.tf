# ######################################################################################################################
# # DATABASE MIGRATION SERVICE (DMS)
# ######################################################################################################################
module "database_migration_service" {
    source                   = "../../modules/dms"
    # ENDPOINT
    dms_endpoint_database_name               = "${var.dms_endpoint_database_name}" 
    dms_endpoint_name                        = "${var.dms_endpoint_name}" 
    dms_endpoint_type                        = "${var.dms_endpoint_type}" 
    dms_endpoint_engine_name                 = "${var.dms_endpoint_engine_name}" 
    dms_endpoint_extra_connection_attributes = "${var.dms_endpoint_extra_connection_attributes}" 
    dms_endpoint_kms_key_arn                 = "${var.dms_endpoint_kms_key_arn}" 
    dms_endpoint_password                    = "${var.dms_endpoint_password}" 
    dms_endpoint_port                        = "${var.dms_endpoint_port}" 
    dms_endpoint_server_name                 = "${var.dms_endpoint_server_name}" 
    dms_endpoint_ssl_mode                    = "${var.dms_endpoint_ssl_mode}" 

    # REPLICATION SUBNET GROUP
    dms_replication_subnet_group_description = "${var.dms_replication_subnet_group_description}" 
    dms_replication_subnet_group_name        = "${var.dms_replication_subnet_group_name}" 
    dms_replication_subnet_group_ids         = "${var.dms_replication_subnet_group_ids}" 

    # REPLICATION INSTANCE
    dms_replication_instance_allocated_storage          = "${var.dms_replication_instance_allocated_storage}" 
    dms_replication_instance_apply_immediately          = "${var.dms_replication_instance_apply_immediately}" 
    dms_replication_instance_auto_minor_version_upgrade = "${var.dms_replication_instance_auto_minor_version_upgrade}" 
    dms_replication_instance_availability_zone          = "${var.dms_replication_instance_availability_zone}" 
    dms_replication_instance_engine_version             = "${var.dms_replication_instance_engine_version}" 
    dms_replication_instance_kms_key_arn                = "${var.dms_replication_instance_kms_key_arn}" 
    dms_replication_instance_multi_az                   = "${var.dms_replication_instance_multi_az}" 
    dms_replication_instance_publicly_accessible        = "${var.dms_replication_instance_publicly_accessible}" 
    dms_replication_instance_class                      = "${var.dms_replication_instance_class}" 
    dms_replication_instance_name                       = "${var.dms_replication_instance_name}" 
    # dms_replication_instance_vpc_security_group_ids     = "${var.dms_replication_instance_vpc_security_group_ids}" 

    # REPLICATION TASK
    dms_replication_task_migration_type      = "${var.dms_replication_task_migration_type}" 
    dms_replication_task_name                = "${var.dms_replication_task_name}" 
    dms_replication_task_settings            = "${var.dms_replication_task_settings}" 
    dms_replication_task_source_endpoint_arn = "${var.dms_replication_task_source_endpoint_arn}" 
    dms_replication_task_table_mappings      = "${var.dms_replication_task_table_mappings}" 
    dms_replication_task_target_endpoint_arn = "${var.dms_replication_task_target_endpoint_arn}" 
    
}
