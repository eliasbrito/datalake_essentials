#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------
#########################################
#####     SOURCE ENDPOINT          ######
#########################################
variable source_dms_endpoint_database_name {
  type        = string
  default     = "source-database"
}
variable source_dms_endpoint_name {
  type        = string
  default     = "source-dms-endpoint"
}
variable source_dms_endpoint_type {
  type        = string
  default     = "source"   
}
variable source_dms_endpoint_engine_name {
  type        = string
  default     = "aurora"
}
variable source_dms_endpoint_extra_connection_attributes {
  type        = string
  default     = ""
}
variable source_dms_endpoint_kms_key_arn {
  type        = string
  default     = ""
}
variable source_dms_endpoint_password {
  type        = string
  default     = ""
}
variable source_dms_endpoint_port {
  type        = number
  default     = null
}
variable source_dms_endpoint_server_name {
  type        = string
  default     = ""
}
variable source_dms_endpoint_ssl_mode {
  type        = string
  default     = ""
}
variable source_dms_endpoint_username {
  type        = string
  default     = "" 
}

#########################################
#####     TARGET ENDPOINT          ######
#########################################
variable target_dms_endpoint_database_name {
  type        = string
  default     = "target-database"
}
variable target_dms_endpoint_name {
  type        = string
  default     = "target-dms-endpoint"
}
variable target_dms_endpoint_type {
  type        = string
  default     = "target"   
}
variable target_dms_endpoint_engine_name {
  type        = string
  default     = "aurora"
}
variable target_dms_endpoint_extra_connection_attributes {
  type        = string
  default     = ""
}
variable target_dms_endpoint_kms_key_arn {
  type        = string
  default     = ""
}
variable target_dms_endpoint_password {
  type        = string
  default     = ""
}
variable target_dms_endpoint_port {
  type        = number
  default     = null
}
variable target_dms_endpoint_server_name {
  type        = string
  default     = ""
}
variable target_dms_endpoint_ssl_mode {
  type        = string
  default     = ""
}
variable target_dms_endpoint_username {
  type        = string
  default     = "" 
}
#########################################
####   REPLICATION SUBNET GROUP    ######
#########################################
variable dms_replication_subnet_group_description {
  type        = string
  default     = "none"
}
variable dms_replication_subnet_group_name {
  type        = string
  default     = "dms-replication-subnet-group"
}
variable dms_replication_subnet_id_0 {
  type        = string
  default     = ""
}
variable dms_replication_subnet_id_1 {
  type        = string
  default     = ""
}


#########################################
#####   REPLICATION INSTANCE       ######
#########################################
variable dms_replication_instance_allocated_storage {
  type        = number
  default     = 50
}
variable dms_replication_instance_apply_immediately {
  type        = bool
  default     = true
}
variable dms_replication_instance_auto_minor_version_upgrade {
  type        = bool
  default     = true
}
variable dms_replication_instance_availability_zone {
  type        = string
  default     = "us-east-1a"
}
variable dms_replication_instance_engine_version {
  type        = string
  default     = "3.4.7"
}
variable dms_replication_instance_kms_key_arn {
  type        = string
  default     = ""
}
variable dms_replication_instance_multi_az {
  type        = bool
  default     = false
}
variable dms_replication_instance_publicly_accessible {
  type        = bool
  default     = true
}
variable dms_replication_instance_class {
  type        = string
  default     = "dms.t3.micro"
}
variable dms_replication_instance_name {
  type        = string
  default     = "dms-replication-instance"
}
variable dms_replication_instance_vpc_security_group_ids {
  type        = string
  default     = ""
}


#########################################
######      REPLICATION TASK       ######
#########################################
variable dms_replication_task_migration_type {
  type        = string
  default     = "full-load"
}
variable dms_replication_task_name {
  type        = string
  default     = "dms-replication-task"
}
variable dms_replication_task_settings {
  type        = string
  default     = ""
}
variable dms_replication_task_table_mappings {
  type        = string
  default     = "{\"rules\":[{\"rule-type\":\"selection\",\"rule-id\":\"1\",\"rule-name\":\"1\",\"object-locator\":{\"schema-name\":\"%\",\"table-name\":\"%\"},\"rule-action\":\"include\"}]}"
}