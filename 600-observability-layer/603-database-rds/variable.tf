variable "aws_region" {
  description = "AWS region."
  type        = string
  default     = "us-east-1"
}

variable "rds_username" {
  description = "The OpenMetadata Postgres database user"
  type        = string
}

variable "rds_instance_class" {
  description = "The OpenMetadata Postgres instance class"
  type        = string
}

variable "rds_engine" {
  description = "The OpenMetadata database RDS engine"
  type        = string
}
variable "rds_engine_version" {
  description = "The OpenMetadata database RDS engine version"
  type        = string
  default     = "8.0.40"
}
variable "rds_allocated_storage" {
  description = "The OpenMetadata database RDS allocated storage"
  type        = number
  default     = 20
}
variable "rds_storage_type" {
  description = "The OpenMetadata database RDS storage type"
  type        = string
  default     = "standard"
}
variable "rds_db_name" {
  description = "The OpenMetadata database name"
  type        = string
  default     = "openmetadata_db"
}
variable "rds_backup_retention" {
  description = "The RDS Backup retention period"
  type        = number
  default     = 7
}
variable "rds_backup_window" {
  description = "The RDS Backup window"
  type        = string
  default     = "01:00-03:00"
}
variable "rds_maintenance_window" {
  description = "The RDS maintenace window"
  type        = string
  default     = "sun:05:00-sun:06:00"
}

variable "ecr_db_creation_repository_name" {
  type    = string
  default = "openmetadata-db-creation"
}
