#------------------------------------------------------------------------------
# Variables
#------------------------------------------------------------------------------
#########################################
#####     SOURCE ENDPOINT          ######
#########################################
<<<<<<< HEAD:300-processing-layer/303-dms/variables.tf

variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "project_name" {
  type    = string
  default = "DataLake Essentials"
}

variable source_dms_endpoint_database_name {
=======
variable "source_dms_endpoint_database_name" {
>>>>>>> e3a25e7074c5e4dbf23455a08cb3b575039e0200:200-storage-layer/201-dms/variables.tf
  description = "Name of the endpoint database"
  type        = string
  default     = "source-database"
}
variable "source_dms_endpoint_name" {
  description = "Database endpoint indetifier"
  type        = string
  default     = "source-dms-endpoint"
}
variable "source_dms_endpoint_type" {
  description = "Type of endpoint"
  type        = string
  default     = "source"
}
variable "source_dms_endpoint_engine_name" {
  description = "Type of engine for the endpoint"
  type        = string
  default     = "aurora"
}
variable "source_dms_endpoint_extra_connection_attributes" {
  description = "Additional attributes associated with the connection"
  type        = string
  default     = ""
}
<<<<<<< HEAD:300-processing-layer/303-dms/variables.tf
variable source_dms_endpoint_password {
=======
variable "source_dms_endpoint_kms_key_arn" {
  description = "ARN for the KMS key that will be used to encrypt the connection"
  type        = string
  default     = ""
}
variable "source_dms_endpoint_password" {
>>>>>>> e3a25e7074c5e4dbf23455a08cb3b575039e0200:200-storage-layer/201-dms/variables.tf
  description = "Password to be used to login to the endpoint database"
  type        = string
  default     = "source-endpoint-password"
}
variable "source_dms_endpoint_port" {
  description = "Port used by the endpoint database"
  type        = number
  default     = 3306
}
variable "source_dms_endpoint_server_name" {
  description = "Host name of the server"
  type        = string
  default     = "source-datalake-foundation-server"
}
variable "source_dms_endpoint_ssl_mode" {
  description = "SSL mode to use for the connection"
  type        = string
  default     = "none"
}
variable "source_dms_endpoint_username" {
  description = "User name to be used to login to the endpoint database"
  type        = string
  default     = "source-endpoint-username"
}

#########################################
#####     TARGET ENDPOINT          ######
#########################################
variable "target_dms_endpoint_database_name" {
  description = "Name of the endpoint database"
  type        = string
  default     = "target-database"
}
variable "target_dms_endpoint_name" {
  description = "Database endpoint indetifier"
  type        = string
  default     = "target-dms-endpoint"
}
variable "target_dms_endpoint_type" {
  description = "Type of endpoint"
  type        = string
  default     = "target"
}
variable "target_dms_endpoint_engine_name" {
  description = "Type of engine for the endpoint"
  type        = string
  default     = "aurora"
}
variable "target_dms_endpoint_extra_connection_attributes" {
  description = "Additional attributes associated with the connection"
  type        = string
  default     = ""
}
<<<<<<< HEAD:300-processing-layer/303-dms/variables.tf
variable target_dms_endpoint_password {
=======
variable "target_dms_endpoint_kms_key_arn" {
  description = "ARN for the KMS key that will be used to encrypt the connection."
  type        = string
  default     = ""
}
variable "target_dms_endpoint_password" {
>>>>>>> e3a25e7074c5e4dbf23455a08cb3b575039e0200:200-storage-layer/201-dms/variables.tf
  description = "Password to be used to login to the endpoint database."
  type        = string
  default     = "target-endpoint-password"
}
variable "target_dms_endpoint_port" {
  description = "Port used by the endpoint database"
  type        = number
  default     = 3306
}
variable "target_dms_endpoint_server_name" {
  description = "Host name of the server"
  type        = string
  default     = "target-datalake-foundation-server"
}
variable "target_dms_endpoint_ssl_mode" {
  description = "SSL mode to use for the connection"
  type        = string
  default     = "none"
}
variable "target_dms_endpoint_username" {
  description = "User name to be used to login to the endpoint database"
  type        = string
  default     = "target-endpoint-username"
}
#########################################
####   REPLICATION SUBNET GROUP    ######
#########################################
variable "dms_replication_subnet_group_description" {
  description = "Subnet Group description"
  type        = string
  default     = "none"
}
variable "dms_replication_subnet_group_name" {
  description = "The name for the replication subnet group"
  type        = string
  default     = "dms-replication-subnet-group"
}
<<<<<<< HEAD:300-processing-layer/303-dms/variables.tf
=======
variable "dms_replication_subnet_id_0" {
  description = "A list of the EC2 subnet IDs for the subnet group"
  type        = string
  default     = ""
}
variable "dms_replication_subnet_id_1" {
  description = "A list of the EC2 subnet IDs for the subnet group"
  type        = string
  default     = ""
}

>>>>>>> e3a25e7074c5e4dbf23455a08cb3b575039e0200:200-storage-layer/201-dms/variables.tf

#########################################
#####   REPLICATION INSTANCE       ######
#########################################
variable "dms_replication_instance_allocated_storage" {
  description = "The amount of storage to be initially allocated for the replication instance"
  type        = number
  default     = 50
}
variable "dms_replication_instance_apply_immediately" {
  description = "Indicates whether the changes should be applied immediately or during the next maintenance window"
  type        = bool
  default     = false
}
variable "dms_replication_instance_auto_minor_version_upgrade" {
  description = "Indicates that minor engine upgrades will be applied automatically to the replication instance during the maintenance window"
  type        = bool
  default     = false
}
variable "dms_replication_instance_availability_zone" {
  description = "The EC2 Availability Zone that the replication instance will be created in"
  type        = string
  default     = ""
}
variable "dms_replication_instance_engine_version" {
  description = "The engine version number of the replication instance"
  type        = string
  default     = ""
}
<<<<<<< HEAD:300-processing-layer/303-dms/variables.tf
variable dms_replication_instance_multi_az {
=======
variable "dms_replication_instance_kms_key_arn" {
  description = "The name for the replication subnet group"
  type        = string
  default     = ""
}
variable "dms_replication_instance_multi_az" {
>>>>>>> e3a25e7074c5e4dbf23455a08cb3b575039e0200:200-storage-layer/201-dms/variables.tf
  description = " Specifies if the replication instance is a multi-az deployment"
  type        = bool
  default     = false
}
variable "dms_replication_instance_publicly_accessible" {
  description = "Specifies the accessibility options for the replication instance"
  type        = bool
  default     = false
}
variable "dms_replication_instance_class" {
  description = "Instance Class"
  type        = string
  default     = "dms.t3.micro"
}
variable "dms_replication_instance_name" {
  description = "The replication instance identifier"
  type        = string
  default     = "dms-replication-instance"
}
<<<<<<< HEAD:300-processing-layer/303-dms/variables.tf
=======
variable "dms_replication_instance_vpc_security_group_ids" {
  description = " A list of VPC security group IDs to be used with the replication instance"
  type        = string
  default     = ""
}

>>>>>>> e3a25e7074c5e4dbf23455a08cb3b575039e0200:200-storage-layer/201-dms/variables.tf

#########################################
######      REPLICATION TASK       ######
#########################################
variable "dms_replication_task_migration_type" {
  description = "The migration type"
  type        = string
  default     = "full-load"
}
variable "dms_replication_task_name" {
  description = "The replication task identifier"
  type        = string
  default     = "dms-replication-task"
}
variable "dms_replication_task_settings" {
  description = "An escaped JSON string that contains the task settings"
  type        = string
  default     = ""
}
variable "dms_replication_task_table_mappings" {
  description = "An escaped JSON string that contains the table mappings"
  type        = string
  default     = "{\"rules\":[{\"rule-type\":\"selection\",\"rule-id\":\"1\",\"rule-name\":\"1\",\"object-locator\":{\"schema-name\":\"%\",\"table-name\":\"%\"},\"rule-action\":\"include\"}]}"
}