#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------
#########################################
#######       ENDPOINT             ######
#########################################
variable dms_endpoint_database_name {
  description = "Name of the endpoint database"
  type        = string
  default     = "test"
}
variable dms_endpoint_name {
  description = "Database endpoint indetifier"
  type        = string
  default     = "test-dms-endpoint"
}
variable dms_endpoint_type {
  description = "Type of endpoint"
  type        = string
  default     = "source"   
}
variable dms_endpoint_engine_name {
  description = "Type of engine for the endpoint"
  type        = string
  default     = "aurora"
}
variable dms_endpoint_extra_connection_attributes {
  description = "Additional attributes associated with the connection"
  type        = string
  default     = ""
}
variable dms_endpoint_kms_key_arn {
  description = "Database endpoint indetifier"
  type        = string
  default     = ""
}
variable dms_endpoint_password {
  description = "Database endpoint indetifier"
  type        = string
  default     = "test"
}
variable dms_endpoint_port {
  description = "Port used by the endpoint database"
  type        = number
  default     = 3306
}
variable dms_endpoint_server_name {
  description = "Host name of the server"
  type        = string
  default     = "test"
}
variable dms_endpoint_ssl_mode {
  description = "Database endpoint indetifier"
  type        = string
  default     = "none"
}

#########################################
####   REPLICATION SUBNET GROUP    ######
#########################################
variable dms_replication_subnet_group_description {
  description = "Test replication subnet group"
  type        = string
  default     = "none"
}
variable dms_replication_subnet_group_name {
  description = "The name for the replication subnet group"
  type        = string
  default     = "test-dms-replication-subnet-group"
}
variable dms_replication_subnet_group_ids {
  description = "A list of the EC2 subnet IDs for the subnet group"
  type        = list
  default     = ["",""]
}


#########################################
#####   REPLICATION INSTANCE       ######
#########################################
variable dms_replication_instance_allocated_storage {
  description = "The amount of storage to be initially allocated for the replication instance"
  type        = number
  default     = 20
}
variable dms_replication_instance_apply_immediately {
  description = "Indicates whether the changes should be applied immediately or during the next maintenance window"
  type        = bool
  default     = true
}
variable dms_replication_instance_auto_minor_version_upgrade {
  description = "Indicates that minor engine upgrades will be applied automatically to the replication instance during the maintenance window"
  type        = bool
  default     = true
}
variable dms_replication_instance_availability_zone {
  description = "The EC2 Availability Zone that the replication instance will be created in"
  type        = string
  default     = "us-east-1"
}
variable dms_replication_instance_engine_version {
  description = "The engine version number of the replication instance"
  type        = string
  default     = "3.1.4"
}
variable dms_replication_instance_kms_key_arn {
  description = "The name for the replication subnet group"
  type        = string
  default     = ""
}
variable dms_replication_instance_multi_az {
  description = " Specifies if the replication instance is a multi-az deployment"
  type        = bool
  default     = false
}
variable dms_replication_instance_publicly_accessible {
  description = "Specifies the accessibility options for the replication instance"
  type        = bool
  default     = true
}
variable dms_replication_instance_class {
  description = "Instance Class"
  type        = string
  default     = "dms.t2.micro"
}
variable dms_replication_instance_name {
  description = "The replication instance identifier"
  type        = string
  default     = "test-dms-replication-instance"
}
# variable dms_replication_instance_vpc_security_group_ids {
#   description = " A list of VPC security group IDs to be used with the replication instance"
#   type        = list
#   default     = ["",""]
# }


#########################################
######      REPLICATION TASK       ######
#########################################
variable dms_replication_task_migration_type {
  description = "The migration type"
  type        = string
  default     = "full-load"
}
variable dms_replication_task_name {
  description = "The replication task identifier"
  type        = string
  default     = "test-dms-replication-task"
}
variable dms_replication_task_settings {
  description = "An escaped JSON string that contains the task settings"
  type        = string
  default     = ""
}
variable dms_replication_task_source_endpoint_arn {
  description = "The arn string that uniquely identifies the source endpoint"
  type        = string
  default     = ""
}
variable dms_replication_task_table_mappings {
  description = "An escaped JSON string that contains the table mappings"
  type        = string
  default     = ""
}
variable dms_replication_task_target_endpoint_arn {
  description = " The arn string that uniquely identifies the target endpoint"
  type        = string
  default     = ""
}